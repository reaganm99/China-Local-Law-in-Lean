import Std

/- 《辽宁省海洋渔业船舶安全条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2026-07-29，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省海洋渔业船舶安全条例»

/- 原文
第二十条　渔港所有者或者经营者应当履行下列安全职责：
（一）遵守渔港管理章程，制定渔港安全管理规章制度，加强渔港安全管理和安全教育培训，完善渔港安全生产条件，建立健全渔港安全生产责任制，制定应急预案并组织应急演练；
（二）合理规划停泊、卸货、供油、明火作业等区域，落实防火防爆措施；
（三）按照有关规定配备监控、救生等设施设备并保持完好状态；
（四）疏浚渔港港池，及时消除各类安全隐患，保障港口设施正常运行、渔港通航安全；
（五）接受船舶进港避风、防风暴潮等紧急避险；
（六）协助开展渔港内船舶安全检查，发现违法行为及时向渔业执法机构报告；
（七）法律、法规规定的其他职责。
渔港所在地的县渔业渔政主管部门应当组织制定渔港管理章程，经本级人民政府批准后，向社会公布。渔港管理章程应当包括渔港地理位置、通航条件、渔船进出港规则、经营服务要求以及安全生产与生态环境保护等事项。
渔港所有者或者经营者和渔业渔政主管部门应当加强渔港智慧化建设，实现渔港实时监控、船舶进出港自动识别、违法违规船舶进出港自动报警、与全省渔业船舶管理信息系统数据共享。鼓励有条件的渔港采取封闭管理方式。
-/

/- 渔港管理章程的制定与公布。渔港所在地县渔业渔政主管部门组织制定章程，经本级人民政府批准后向社会公布。 -/
def charterReadyForPublication (organizedByLocalCountyDepartment approvedBySameLevelGovernment : Bool) :
    Bool :=
  organizedByLocalCountyDepartment && approvedBySameLevelGovernment

theorem charterPublicationRequiresApproval (organized : Bool) :
    charterReadyForPublication organized false = false := by
  cases organized <;> rfl

example : charterReadyForPublication true true = true := rfl
example : charterReadyForPublication false true = false := rfl

/- 原文
第二十四条　违反本条例第七条规定，渔业船舶检验机构违规实施检验的，责令改正，并对直接负责的主管人员和其他直接责任人员，依法给予处分；已签发的渔业船舶检验证书无效。
-/

/- 违规检验的行政处理。渔业船舶检验机构违反第七条实施检验时责令改正，已经签发的证书无效。 -/
def inspectionAdministrativeEffect (violatedArticleSeven certificateIssued : Bool) : Bool × Bool :=
  (violatedArticleSeven, violatedArticleSeven && certificateIssued)

theorem correctionDoesNotRequireIssuedCertificate :
    inspectionAdministrativeEffect true false = (true, false) := rfl

example : inspectionAdministrativeEffect true true = (true, true) := rfl
example : inspectionAdministrativeEffect false true = (false, false) := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省海洋渔业船舶安全条例»
