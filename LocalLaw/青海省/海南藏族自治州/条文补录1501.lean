import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第三十条（节选）　支持清洁能源企业通过股权、绿色企业债券、资产证券化、不动产投资信托等方式融资。
支持事项
-/
def check_aa407425dced_30 : Rule := ⟨.support, "", none, "清洁能源企业通过股权、绿色企业债券、资产证券化、不动产投资信托等方式融资"⟩
theorem rule_aa407425dced_30 (e : Evidence) (c : Claim) :
    review check_aa407425dced_30 e c = .matchesText ↔ applies check_aa407425dced_30 e c :=
  matches_iff check_aa407425dced_30 e c
example : tests check_aa407425dced_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海南藏族自治州快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd5286c16ea
原文节选
第十三条（节选）　鼓励经营快递业务的企业为从业人员购买人身意外伤害保险等商业保险。
鼓励事项
-/
def check_8bb3989fbee3_13 : Rule := ⟨.encourage, "", none, "经营快递业务的企业为从业人员购买人身意外伤害保险等商业保险"⟩
theorem rule_8bb3989fbee3_13 (e : Evidence) (c : Claim) :
    review check_8bb3989fbee3_13 e c = .matchesText ↔ applies check_8bb3989fbee3_13 e c :=
  matches_iff check_8bb3989fbee3_13 e c
example : tests check_8bb3989fbee3_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
