import Std

/- 《浙江省交通建设工程质量和安全生产管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2020-11-27
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
-/

namespace LocalLaw.«浙江省».«本级».«浙江省交通建设工程质量和安全生产管理条例»

/- 原文
第二十三条　施工、监理单位设立的试验检测机构或者工地临时试验室，应当按照规定要求配备具有相应知识技能的专业人员和必需的仪器设备，定期开展仪器设备检定、校准和检测能力的验证、比对，在核定的专业和项目参数范围内按照规范开展试验检测，保证检测结果真实、准确、完整。
向社会提供服务的试验检测单位，应当依法取得计量认证合格证书，不得同时接受建设、监理、施工等两个以上单位对同一工程内容的试验检测委托。
-/

/- 面向社会提供试验检测服务的单位。对同一工程内容并行接受两个以上单位的委托，触发禁止。 -/
def concurrentMandatesBarred (publicService : Bool) (clientsForSameContent : Nat) : Bool :=
  publicService && decide (2 ≤ clientsForSameContent)

def publicTestingPermitted (certified : Bool) (clientsForSameContent : Nat) : Bool :=
  certified && !(concurrentMandatesBarred true clientsForSameContent)

theorem certifiedProviderStillBarred (clients : Nat) (h : 2 ≤ clients) :
    publicTestingPermitted true clients = false := by
  simp [publicTestingPermitted, concurrentMandatesBarred, h]

example : publicTestingPermitted true 1 = true := by decide
example : publicTestingPermitted true 2 = false := by decide
example : publicTestingPermitted false 1 = false := by decide

/- 原文
第三十六条　法律、法规规定以工程合同价款作为罚款基数的，工程合同价款可以根据违法行为直接涉及或者可能影响的分项工程、分部工程、单位工程或者标段工程范围确定。
-/

/- 以工程合同价款作为罚款基数时的范围选择。法律法规规定以工程合同价款为罚款基数时，直接涉及或者可能影响的法定工程范围可以作为价款确定范围。 -/
inductive ContractScope where
  | item | division | unit | bidSection | other

def listedScope : ContractScope → Bool
  | .other => false
  | _ => true

def mayUseContractScope (statutoryBase : Bool) (scope : ContractScope)
    (directlyInvolved potentiallyAffected : Bool) : Bool :=
  statutoryBase && listedScope scope && (directlyInvolved || potentiallyAffected)

theorem potentialImpactAllowsScope (scope : ContractScope) (h : listedScope scope = true) :
    mayUseContractScope true scope false true = true := by
  simp [mayUseContractScope, h]

example : mayUseContractScope true .division false true = true := by decide
example : mayUseContractScope true .other true false = false := by decide
example : mayUseContractScope false .item true false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省交通建设工程质量和安全生产管理条例»
