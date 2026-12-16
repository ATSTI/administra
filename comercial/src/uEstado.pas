unit uEstado;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPai, DB, Menus, XPMenu, StdCtrls, Buttons, ExtCtrls, MMJPanel,
  FMTBcd, Grids, DBGrids, Mask, DBCtrls, DBClient, Provider, SqlExpr,
  EDBFind, dxCore, dxButton;

type
  TfEstado = class(TfPai)
    sds: TSQLDataSet;
    sdsUF: TStringField;
    sdsICMS: TFloatField;
    sdsREDUCAO: TFloatField;
    sdsCFNOME: TStringField;
    sdsIPI: TFloatField;
    dsp: TDataSetProvider;
    cds_estado: TClientDataSet;
    cds_estadoCFOP: TStringField;
    cds_estadoUF: TStringField;
    cds_estadoICMS: TFloatField;
    cds_estadoREDUCAO: TFloatField;
    cds_estadoCFNOME: TStringField;
    cds_estadoIPI: TFloatField;
    DBText2: TDBText;
    sdsCFOP: TStringField;
    sdsICMS_SUBSTRIB: TFloatField;
    sdsICMS_SUBSTRIB_IC: TFloatField;
    sdsICMS_SUBSTRIB_IND: TFloatField;
    cds_estadoICMS_SUBSTRIB: TFloatField;
    cds_estadoICMS_SUBSTRIB_IC: TFloatField;
    cds_estadoICMS_SUBSTRIB_IND: TFloatField;
    sdsCST: TStringField;
    cds_estadoCST: TStringField;
    sdsCODESTADO: TIntegerField;
    cds_estadoCODESTADO: TIntegerField;
    sdsPIS: TFloatField;
    sdsCOFINS: TFloatField;
    cds_estadoPIS: TFloatField;
    cds_estadoCOFINS: TFloatField;
    sdsCSTIPI: TStringField;
    sdsCSTPIS: TStringField;
    sdsCSTCOFINS: TStringField;
    sdsDADOSADC1: TStringField;
    sdsDADOSADC2: TStringField;
    sdsDADOSADC3: TStringField;
    sdsDADOSADC4: TStringField;
    cds_estadoCSTIPI: TStringField;
    cds_estadoCSTPIS: TStringField;
    cds_estadoCSTCOFINS: TStringField;
    cds_estadoDADOSADC1: TStringField;
    cds_estadoDADOSADC2: TStringField;
    cds_estadoDADOSADC3: TStringField;
    cds_estadoDADOSADC4: TStringField;
    sdsNAOENVFATURA: TStringField;
    cds_estadoNAOENVFATURA: TStringField;
    sdsDADOSADC5: TStringField;
    sdsDADOSADC6: TStringField;
    cds_estadoDADOSADC5: TStringField;
    cds_estadoDADOSADC6: TStringField;
    Label3: TLabel;
    Label4: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    Label5: TLabel;
    CheckBox1: TCheckBox;
    DBGrid1: TDBGrid;
    GroupBox1: TGroupBox;
    DBEdit15: TDBEdit;
    DBEdit16: TDBEdit;
    DBEdit17: TDBEdit;
    DBEdit18: TDBEdit;
    DBEdit19: TDBEdit;
    DBEdit20: TDBEdit;
    Label18: TLabel;
    sdsCSOSN: TStringField;
    cds_estadoCSOSN: TStringField;
    DBLookupComboBox3: TDBLookupComboBox;
    sdsTFiscal: TSQLDataSet;
    sdsTFiscalCODFISCAL: TStringField;
    sdsTFiscalDESCRICAO: TStringField;
    dspTFiscal: TDataSetProvider;
    cdsTFiscal: TClientDataSet;
    cdsTFiscalCODFISCAL: TStringField;
    cdsTFiscalDESCRICAO: TStringField;
    DtSrcTFiscal: TDataSource;
    sdsCODFISCAL: TStringField;
    cds_estadoCODFISCAL: TStringField;
    panelAjuda: TPanel;
    Memo1: TMemo;
    sdsALIQ_CUPOM: TStringField;
    cds_estadoALIQ_CUPOM: TStringField;
    Label38: TLabel;
    sdsVBCUFDEST: TFloatField;
    sdsPFCPUFDEST: TFloatField;
    sdsPICMSUFDEST: TFloatField;
    sdsPICMSINTER: TFloatField;
    sdsPICMSINTERPART: TFloatField;
    sdsVFCPUFDEST: TFloatField;
    sdsVICMSUFDEST: TFloatField;
    sdsVICMSUFREMET: TFloatField;
    sdsCST_IPI_CENQ: TStringField;
    cds_estadoVBCUFDEST: TFloatField;
    cds_estadoPFCPUFDEST: TFloatField;
    cds_estadoPICMSUFDEST: TFloatField;
    cds_estadoPICMSINTER: TFloatField;
    cds_estadoPICMSINTERPART: TFloatField;
    cds_estadoVFCPUFDEST: TFloatField;
    cds_estadoVICMSUFDEST: TFloatField;
    cds_estadoVICMSUFREMET: TFloatField;
    cds_estadoCST_IPI_CENQ: TStringField;
    GroupBox2: TGroupBox;
    Label15: TLabel;
    DBEdit12: TDBEdit;
    Label7: TLabel;
    DBEdit5: TDBEdit;
    Label22: TLabel;
    DBEdit23: TDBEdit;
    GroupBox3: TGroupBox;
    Label16: TLabel;
    DBEdit13: TDBEdit;
    Label9: TLabel;
    DBEdit10: TDBEdit;
    GroupBox4: TGroupBox;
    Label17: TLabel;
    DBEdit14: TDBEdit;
    DBEdit11: TDBEdit;
    Label14: TLabel;
    GroupBox5: TGroupBox;
    Label13: TLabel;
    DBEdit9: TDBEdit;
    Label21: TLabel;
    DBEdit3: TDBEdit;
    Label6: TLabel;
    DBEdit4: TDBEdit;
    GroupBox6: TGroupBox;
    Label10: TLabel;
    DBEdit6: TDBEdit;
    Label11: TLabel;
    DBEdit7: TDBEdit;
    Label12: TLabel;
    DBEdit8: TDBEdit;
    GroupBox7: TGroupBox;
    Label19: TLabel;
    DBEdit21: TDBEdit;
    GroupBox8: TGroupBox;
    Label20: TLabel;
    DBEdit22: TDBEdit;
    GroupBox9: TGroupBox;
    Label8: TLabel;
    DBEdit41: TDBEdit;
    Label23: TLabel;
    DBEdit42: TDBEdit;
    Label24: TLabel;
    DBEdit35: TDBEdit;
    Label25: TLabel;
    DBEdit36: TDBEdit;
    sdsCST_IBS_CBS: TStringField;
    sdsCCLASSTRIB: TStringField;
    sdsP_IBS: TFloatField;
    sdsP_CBS: TFloatField;
    sdsREDUCAO_IBS: TFloatField;
    sdsREDUCAO_CBS: TFloatField;
    cds_estadoCST_IBS_CBS: TStringField;
    cds_estadoCCLASSTRIB: TStringField;
    cds_estadoP_IBS: TFloatField;
    cds_estadoP_CBS: TFloatField;
    cds_estadoREDUCAO_IBS: TFloatField;
    cds_estadoREDUCAO_CBS: TFloatField;
    GroupBox10: TGroupBox;
    DBEdit24: TDBEdit;
    DBEdit25: TDBEdit;
    DBEdit26: TDBEdit;
    DBEdit27: TDBEdit;
    DBEdit28: TDBEdit;
    DBEdit29: TDBEdit;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    GroupBox11: TGroupBox;
    DBEdit30: TDBEdit;
    dxButton11: TdxButton;
    sdsCBENEF: TStringField;
    cds_estadoCBENEF: TStringField;
    procedure DtSrcStateChange(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnProcurarClick(Sender: TObject);
    procedure cds_estadoReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure cds_estadoPostError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);
    procedure btnGravarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure DBGrid1CellClick(Column: TColumn);
    procedure DBGrid1TitleClick(Column: TColumn);
    procedure CheckBox1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure Label19Click(Sender: TObject);
    procedure Label15Click(Sender: TObject);
    procedure Label16Click(Sender: TObject);
    procedure Label17Click(Sender: TObject);
    procedure Label13Click(Sender: TObject);
    procedure dxButton11Click(Sender: TObject);
  private
    { Private declarations }
  public
    sqlCfop: String;
    { Public declarations }
  end;

var
  fEstado: TfEstado;

implementation

uses uComercial, UDm, uProcurar, sCtrlResize, uCfop, uTributosInfo;

{$R *.dfm}

procedure TfEstado.DtSrcStateChange(Sender: TObject);
begin
  Incluir := 'S';
  Alterar := 'S';
  Excluir := 'S';
  Cancelar := 'S';
  Procurar := 'S';
  inherited;

end;

procedure TfEstado.btnIncluirClick(Sender: TObject);
begin
  inherited;
  DBEdit1.SetFocus;
end;

procedure TfEstado.FormShow(Sender: TObject);
begin
  inherited;
  if (cds_estado.Active) then
    cds_estado.Close;
  cds_estado.CommandText := sqlCfop;
  cds_estado.Open;
  if (not cdsTFiscal.Active) then
      cdsTFiscal.Open;
  DecimalSeparator := ',';
end;

procedure TfEstado.btnProcurarClick(Sender: TObject);
begin
  fCfop := TfCfop.Create(Application);
  try
    fCfop.ShowModal;
  finally
    fCfop.Free;
  end;
end;

procedure TfEstado.cds_estadoReconcileError(DataSet: TCustomClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind;
  var Action: TReconcileAction);
begin
  inherited;
  MessageDlg('N�o � poss�vel gravar o registro. Erro : ' + E.Message , mtWarning,
        [mbOk], 0);
end;

procedure TfEstado.cds_estadoPostError(DataSet: TDataSet;
  E: EDatabaseError; var Action: TDataAction);
begin
  inherited;
  MessageDlg('N�o � poss�vel gravar o registro. Erro : ' + E.Message , mtWarning,
        [mbOk], 0);

end;

procedure TfEstado.btnGravarClick(Sender: TObject);
begin
  if (cds_estado.State in [dsInsert]) then
  begin
    if dm.c_6_genid.Active then
      dm.c_6_genid.Close;
    dm.c_6_genid.CommandText := 'SELECT CAST(GEN_ID(GENESTADO_ICMS, 1) AS INTEGER) AS CODIGO FROM RDB$DATABASE';
    dm.c_6_genid.Open;
    cds_estadoCODESTADO.AsInteger := dm.c_6_genid.Fields[0].AsInteger;
    dm.c_6_genid.Close;
  end;
  inherited;
end;

procedure TfEstado.btnExcluirClick(Sender: TObject);
var str: string;
begin
  inherited;
  str := 'DELETE FROM ESTADO_ICMS ';
  str := str + ' WHERE CODESTADO = ' + IntToStr(cds_estadoCODESTADO.AsInteger);
  dm.sqlsisAdimin.ExecuteDirect(str);
end;

procedure TfEstado.DBGrid1CellClick(Column: TColumn);
begin
  inherited;
  if (cds_estadoNAOENVFATURA.asString = 'S') then
    CheckBox1.Checked := True
  else
    CheckBox1.Checked := False;

end;

procedure TfEstado.DBGrid1TitleClick(Column: TColumn);
begin
  inherited;
  cds_estado.IndexFieldNames := Column.FieldName;
end;

procedure TfEstado.CheckBox1Click(Sender: TObject);
begin
  inherited;
  if (cds_estado.State in [dsBrowse])then
    cds_estado.Edit;
  if (CheckBox1.Checked) then
    cds_estadoNAOENVFATURA.asString := 'S'
  else
    cds_estadoNAOENVFATURA.asString := '';
end;

procedure TfEstado.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (cdsTFiscal.Active) then
      cdsTFiscal.Close;
end;



procedure TfEstado.FormCreate(Sender: TObject);
begin
//  inherited;
  sqlCfop := 'select esta.CODESTADO, esta.CFOP ' +
      ' ,esta.UF, esta.ICMS ,esta.REDUCAO, cfo.CFNOME ' +
      ' ,esta.IPI, esta.CSTIPI, esta.ICMS_SUBSTRIB, esta.ICMS_SUBSTRIB_IC ' +
      ' ,esta.ICMS_SUBSTRIB_IND, esta.CST , esta.PIS , esta.COFINS' +
      ' ,esta.CSTPIS , esta.CSTCOFINS, esta.DADOSADC1, esta.DADOSADC2' +
      ' ,esta.DADOSADC3, esta.DADOSADC4, esta.DADOSADC5, esta.DADOSADC6' +
      ' ,esta.NAOENVFATURA, esta.CSOSN, esta.CODFISCAL, esta.ALIQ_CUPOM ' +
      ' , esta.VBCUFDEST' +
      ' , esta.PFCPUFDEST' +
      ' , esta.PICMSUFDEST' +
      ' , esta.PICMSINTER' +
      ' , esta.PICMSINTERPART' +
      ' , esta.VFCPUFDEST' +
      ' , esta.VICMSUFDEST' +
      ' , esta.VICMSUFREMET' +
      ' , esta.CST_IPI_CENQ ' +
      ' , esta.CST_IBS_CBS ' +
      ' , esta.CCLASSTRIB ' +
      ' , esta.P_IBS ' +
      ' , esta.P_CBS ' +
      ' , esta.REDUCAO_IBS ' +
      ' , esta.REDUCAO_CBS ' +
      ' , esta.CBENEF' +
      ' FROM ESTADO_ICMS esta ' +
      ' left outer join CFOP cfo on cfo.CFCOD = esta.CFOP ' +
      ' order by esta.CFOP';
end;

procedure TfEstado.Label19Click(Sender: TObject);
begin
  inherited;
  if (panelAjuda.Visible = True) then
  begin
    panelAjuda.Visible := False;
  end
  else begin
    Memo1.Lines.Clear;
    Memo1.Lines.Add('ATEN��O : A ATS n�o se responsabiliza pelos valores informados aqui, ');
    Memo1.Lines.Add('esta informa��o e de responsabilidade de seu contador, a tabela');
    Memo1.Lines.Add('abaixo � apenas para auxiliar em sua configura��o.');
    Memo1.Lines.Add(' ');
    Memo1.Lines.Add('A partir da vers�o 2.00 do leiaute da NF-e, o contribuinte');
    Memo1.Lines.Add('emissor do SIMPLES NACIONAL deve informar um dos seguintes');
    Memo1.Lines.Add('C�digo de Situa��o da Opera��o - SIMPLES NACIONAL (CSOSN)');
    Memo1.Lines.Add('em substitui��o ao CST :');
    Memo1.Lines.Add(' ');
    Memo1.Lines.Add('101 - Tributada pelo Simples Nacional com permiss�o de cr�dito;');
    Memo1.Lines.Add('102 - Tributada pelo Simples Nacional sem permiss�o de cr�dito;');
    Memo1.Lines.Add('103 - Isen��o do ICMS no Simples Nacional para faixa de receita bruta;');
    Memo1.Lines.Add('201 - Tributada pelo Simples Nacional com permiss�o de cr�dito e com cobran�a do ICMS por substitui��o tribut�ria;');
    Memo1.Lines.Add('202 - Tributada pelo Simples Nacional sem permiss�o de cr�dito e com cobran�a do ICMS por substitui��o tribut�ria;');
    Memo1.Lines.Add('203 - Isen��o do ICMS no Simples Nacional para faixa de receita bruta e com cobran�a do ICMS por substitui��o tribut�ria;');
    Memo1.Lines.Add('300 - Imune;');
    Memo1.Lines.Add('400 - N�o tributada pelo Simples Nacional;');
    Memo1.Lines.Add('500 - ICMS cobrado anteriormente por substitui��o tribut�ria (substitu�do) ou por antecipa��o;');
    Memo1.Lines.Add('900 - Outros.');
    panelAjuda.Visible := True;
  end;
end;

procedure TfEstado.Label15Click(Sender: TObject);
begin
  if (panelAjuda.Visible = True) then
  begin
    panelAjuda.Visible := False;
  end
  else begin
    Memo1.Lines.Clear;
    Memo1.Lines.Add('ATEN��O : A ATS n�o se responsabiliza pelos valores informados aqui, ');
    Memo1.Lines.Add('esta informa��o e de responsabilidade de seu contador, a tabela');
    Memo1.Lines.Add('abaixo � apenas para auxiliar em sua configura��o.');
    Memo1.Lines.Add(' ');
    Memo1.Lines.Add('TABELA I');
    Memo1.Lines.Add('C�DIGO DA SITUA��O TRIBUT�RIA REFERENTE AO IMPOSTO SOBRE ');
    Memo1.Lines.Add('PRODUTOS INDUSTRIALIZADOS (CST-IPI):');
    Memo1.Lines.Add(' ');
    Memo1.Lines.Add('00 Entrada com Recupera��o de Cr�dito');
    Memo1.Lines.Add('01 Entrada Tribut�vel com Al�quota Zero');
    Memo1.Lines.Add('02 Entrada Isenta');
    Memo1.Lines.Add('03 Entrada N�o-Tributada');
    Memo1.Lines.Add('04 Entrada Imune');
    Memo1.Lines.Add('05 Entrada com Suspens�o');
    Memo1.Lines.Add('49 Outras Entradas');
    Memo1.Lines.Add('50 Sa�da Tributada');
    Memo1.Lines.Add('51 Sa�da Tribut�vel com Al�quota Zero');
    Memo1.Lines.Add('52 Sa�da Isenta');
    Memo1.Lines.Add('53 Sa�da N�o-Tributada');
    Memo1.Lines.Add('54 Sa�da Imune');
    Memo1.Lines.Add('55 Sa�da com Suspens�o');
    Memo1.Lines.Add('99 Outras Sa�das');
    panelAjuda.Visible := True;
  end;
end;

procedure TfEstado.Label16Click(Sender: TObject);
begin
  if (panelAjuda.Visible = True) then
  begin
    panelAjuda.Visible := False;
  end
  else begin
    Memo1.Lines.Clear;
    Memo1.Lines.Add('ATEN��O : A ATS n�o se responsabiliza pelos valores informados aqui, ');
    Memo1.Lines.Add('esta informa��o e de responsabilidade de seu contador, a tabela');
    Memo1.Lines.Add('abaixo � apenas para auxiliar em sua configura��o.');
    Memo1.Lines.Add(' ');
    Memo1.Lines.Add('C�DIGO DA SITUA��O TRIBUT�RIA REFERENTE AO PIS/PASEP (CST-PIS):');
    Memo1.Lines.Add(' ');
    Memo1.Lines.Add('01 - Opera��o Tribut�vel com Al�quota B�sica');
    Memo1.Lines.Add('02 - Opera��o Tribut�vel com Al�quota Diferenciada');
    Memo1.Lines.Add('03 - Opera��o Tribut�vel com Al�quota por Unidade de Medida de Produto');
    Memo1.Lines.Add('04 - Opera��o Tribut�vel Monof�sica - Revenda a Al�quota Zero');
    Memo1.Lines.Add('05 - Opera��o Tribut�vel por Substitui��o Tribut�ria');
    Memo1.Lines.Add('06 - Opera��o Tribut�vel a Al�quota Zero');
    Memo1.Lines.Add('07 - Opera��o Isenta da Contribui��o');
    Memo1.Lines.Add('08 - Opera��o sem Incid�ncia da Contribui��o');
    Memo1.Lines.Add('09 - Opera��o com Suspens�o da Contribui��o');
    Memo1.Lines.Add('49 - Outras Opera��es de Sa�da');
    Memo1.Lines.Add('50 - Opera��o com Direito a Cr�dito - Vinculada Exclusivamente a Receita Tributada no Mercado Interno');
    Memo1.Lines.Add('51 - Opera��o com Direito a Cr�dito � Vinculada Exclusivamente a Receita N�o Tributada no Mercado Interno');
    Memo1.Lines.Add('52 - Opera��o com Direito a Cr�dito - Vinculada Exclusivamente a Receita de Exporta��o');
    Memo1.Lines.Add('53 - Opera��o com Direito a Cr�dito - Vinculada a Receitas Tributadas e N�o-Tributadas no Mercado Interno');
    Memo1.Lines.Add('54 - Opera��o com Direito a Cr�dito - Vinculada a Receitas Tributadas no Mercado Interno e de Exporta��o');
    Memo1.Lines.Add('55 - Opera��o com Direito a Cr�dito - Vinculada a Receitas N�o-Tributadas no Mercado Interno e de Exporta��o');
    Memo1.Lines.Add('56 - Opera��o com Direito a Cr�dito - Vinculada a Receitas Tributadas e N�o-Tributadas no Mercado Interno, e de Exporta��o');
    Memo1.Lines.Add('60 - Cr�dito Presumido - Opera��o de Aquisi��o Vinculada Exclusivamente a Receita Tributada no Mercado Interno');
    Memo1.Lines.Add('61 - Cr�dito Presumido - Opera��o de Aquisi��o Vinculada Exclusivamente a Receita N�o-Tributada no Mercado Interno');
    Memo1.Lines.Add('62 - Cr�dito Presumido - Opera��o de Aquisi��o Vinculada Exclusivamente a Receita de Exporta��o');
    Memo1.Lines.Add('63 - Cr�dito Presumido - Opera��o de Aquisi��o Vinculada a Receitas Tributadas e N�o-Tributadas no Mercado Interno');
    Memo1.Lines.Add('64 - Cr�dito Presumido - Opera��o de Aquisi��o Vinculada a Receitas Tributadas no Mercado Interno e de Exporta��o');
    Memo1.Lines.Add('65 - Cr�dito Presumido - Opera��o de Aquisi��o Vinculada a Receitas N�o-Tributadas no Mercado Interno e de Exporta��o');
    Memo1.Lines.Add('66 - Cr�dito Presumido - Opera��o de Aquisi��o Vinculada a Receitas Tributadas e N�o-Tributadas no Mercado Interno, e de Exporta��o');
    Memo1.Lines.Add('67 - Cr�dito Presumido - Outras Opera��es');
    Memo1.Lines.Add('70 - Opera��o de Aquisi��o sem Direito a Cr�dito');
    Memo1.Lines.Add('71 - Opera��o de Aquisi��o com Isen��o');
    Memo1.Lines.Add('72 - Opera��o de Aquisi��o com Suspens�o');
    Memo1.Lines.Add('73 - Opera��o de Aquisi��o a Al�quota Zero');
    Memo1.Lines.Add('74 - Opera��o de Aquisi��o sem Incid�ncia da Contribui��o');
    Memo1.Lines.Add('75 - Opera��o de Aquisi��o por Substitui��o Tribut�ria');
    Memo1.Lines.Add('98 - Outras Opera��es de Entrada');
    Memo1.Lines.Add('99 - Outras Opera��es');
    panelAjuda.Visible := True;
  end;
end;

procedure TfEstado.Label17Click(Sender: TObject);
begin
  if (panelAjuda.Visible = True) then
  begin
    panelAjuda.Visible := False;
  end
  else begin
    Memo1.Lines.Clear;
    Memo1.Lines.Add('ATEN��O : A ATS n�o se responsabiliza pelos valores informados aqui, ');
    Memo1.Lines.Add('esta informa��o e de responsabilidade de seu contador, a tabela');
    Memo1.Lines.Add('abaixo � apenas para auxiliar em sua configura��o.');
    Memo1.Lines.Add(' ');
    Memo1.Lines.Add('C�DIGO DA SITUA��O TRIBUT�RIA REFERENTE � COFINS (CST-COFINS):');
    Memo1.Lines.Add(' ');
    Memo1.Lines.Add('01 - Opera��o Tribut�vel com Al�quota B�sica');
    Memo1.Lines.Add('02 - Opera��o Tribut�vel com Al�quota Diferenciada');
    Memo1.Lines.Add('03 - Opera��o Tribut�vel com Al�quota por Unidade de Medida de Produto');
    Memo1.Lines.Add('04 - Opera��o Tribut�vel Monof�sica - Revenda a Al�quota Zero');
    Memo1.Lines.Add('05 - Opera��o Tribut�vel por Substitui��o Tribut�ria');
    Memo1.Lines.Add('06 - Opera��o Tribut�vel a Al�quota Zero');
    Memo1.Lines.Add('07 - Opera��o Isenta da Contribui��o');
    Memo1.Lines.Add('08 - Opera��o sem Incid�ncia da Contribui��o');
    Memo1.Lines.Add('09 - Opera��o com Suspens�o da Contribui��o');
    Memo1.Lines.Add('49 - Outras Opera��es de Sa�da');
    Memo1.Lines.Add('50 - Opera��o com Direito a Cr�dito - Vinculada Exclusivamente a Receita Tributada no Mercado Interno');
    Memo1.Lines.Add('51 - Opera��o com Direito a Cr�dito - Vinculada Exclusivamente a Receita N�o-Tributada no Mercado Interno');
    Memo1.Lines.Add('52 - Opera��o com Direito a Cr�dito - Vinculada Exclusivamente a Receita de Exporta��o');
    Memo1.Lines.Add('53 - Opera��o com Direito a Cr�dito - Vinculada a Receitas Tributadas e N�o-Tributadas no Mercado Interno');
    Memo1.Lines.Add('54 - Opera��o com Direito a Cr�dito - Vinculada a Receitas Tributadas no Mercado Interno e de Exporta��o');
    Memo1.Lines.Add('55 - Opera��o com Direito a Cr�dito - Vinculada a Receitas N�o Tributadas no Mercado Interno e de Exporta��o');
    Memo1.Lines.Add('56 - Opera��o com Direito a Cr�dito - Vinculada a Receitas Tributadas e N�o-Tributadas no Mercado Interno e de Exporta��o');
    Memo1.Lines.Add('60 - Cr�dito Presumido - Opera��o de Aquisi��o Vinculada Exclusivamente a Receita Tributada no Mercado Interno');
    Memo1.Lines.Add('61 - Cr�dito Presumido - Opera��o de Aquisi��o Vinculada Exclusivamente a Receita N�o-Tributada no Mercado Interno');
    Memo1.Lines.Add('62 - Cr�dito Presumido - Opera��o de Aquisi��o Vinculada Exclusivamente a Receita de Exporta��o');
    Memo1.Lines.Add('63 - Cr�dito Presumido - Opera��o de Aquisi��o Vinculada a Receitas Tributadas e N�o-Tributadas no Mercado Interno');
    Memo1.Lines.Add('64 - Cr�dito Presumido - Opera��o de Aquisi��o Vinculada a Receitas Tributadas no Mercado Interno e de Exporta��o');
    Memo1.Lines.Add('65 - Cr�dito Presumido - Opera��o de Aquisi��o Vinculada a Receitas N�o-Tributadas no Mercado Interno e de Exporta��o');
    Memo1.Lines.Add('66 - Cr�dito Presumido - Opera��o de Aquisi��o Vinculada a Receitas Tributadas e N�o-Tributadas no Mercado Interno e de Exporta��o');
    Memo1.Lines.Add('67 - Cr�dito Presumido - Outras Opera��es');
    Memo1.Lines.Add('70 - Opera��o de Aquisi��o sem Direito a Cr�dito');
    Memo1.Lines.Add('71 - Opera��o de Aquisi��o com Isen��o');
    Memo1.Lines.Add('72 - Opera��o de Aquisi��o com Suspens�o');
    Memo1.Lines.Add('73 - Opera��o de Aquisi��o a Al�quota Zero');
    Memo1.Lines.Add('74 - Opera��o de Aquisi��o sem Incid�ncia da Contribui��o');
    Memo1.Lines.Add('75 - Opera��o de Aquisi��o por Substitui��o Tribut�ria');
    Memo1.Lines.Add('98 - Outras Opera��es de Entrada');
    Memo1.Lines.Add('99 - Outras Opera��es');
    panelAjuda.Visible := True;
  end;
end;

procedure TfEstado.Label13Click(Sender: TObject);
begin
  if (panelAjuda.Visible = True) then
  begin
    panelAjuda.Visible := False;
  end
  else begin
    Memo1.Lines.Clear;
    Memo1.Lines.Add('ATEN��O : A ATS n�o se responsabiliza pelos valores informados aqui, ');
    Memo1.Lines.Add('esta informa��o e de responsabilidade de seu contador, a tabela');
    Memo1.Lines.Add('abaixo � apenas para auxiliar em sua configura��o.');
    Memo1.Lines.Add(' ');
    Memo1.Lines.Add('C�digo de Situa��o Tribut�ria(CST) na Nota Fiscal Eletr�nica:');
    Memo1.Lines.Add(' ');

    Memo1.Lines.Add('Tabela A � Origem da Mercadoria');
	  Memo1.Lines.Add('  ');

	  Memo1.Lines.Add('Tabela B � Tributa��o pelo ICMS (Vigente desde 1-1-2001)');
    Memo1.Lines.Add('  ');
	  Memo1.Lines.Add('0. Nacional');
	  Memo1.Lines.Add('1. Estrangeira � Importa��o direta');
	  Memo1.Lines.Add('2. Estrangeira � Adquirida no mercado interno');
    Memo1.Lines.Add('  ');
    Memo1.Lines.Add('  ');
	  Memo1.Lines.Add('00. Tributada integralmente');
	  Memo1.Lines.Add('10. Tributada e com cobran�a do ICMS por substitui��o tribut�ria');
	  Memo1.Lines.Add('20. Com redu��o de base de c�lculo');
	  Memo1.Lines.Add('30. Isenta ou n�o tributada e com cobran�a do ICMS por substitui��o tribut�ria');
	  Memo1.Lines.Add('40. Isenta');
	  Memo1.Lines.Add('41. N�o tributada');
	  Memo1.Lines.Add('50. Suspens�o');
	  Memo1.Lines.Add('51. Diferimento');
	  Memo1.Lines.Add('60. ICMS cobrado anteriormente por substitui��o tribut�ria');
	  Memo1.Lines.Add('70. Com redu��o da base de c�lculo e cobran�a do ICMS por substitui��o tribut�ria');
	  Memo1.Lines.Add('90. Outras');
    panelAjuda.Visible := True;
  end;
end;

procedure TfEstado.dxButton11Click(Sender: TObject);
begin
  inherited;
  fTributosInfo := TfTributosInfo.Create(Application);
  try
    fTributosInfo.ShowModal;
  finally
    fTributosInfo.Free;
  end;
end;

end.
