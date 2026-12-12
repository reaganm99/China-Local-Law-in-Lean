import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第四条（节选）　鼓励和支持社会资本参与园林绿化建设和保护。
鼓励与支持事项
-/
def check_3b4c1bf9b062_4 : Rule := ⟨.both, "", none, "社会资本参与园林绿化建设和保护"⟩
theorem rule_3b4c1bf9b062_4 (e : Evidence) (c : Claim) :
    review check_3b4c1bf9b062_4 e c = .matchesText ↔ applies check_3b4c1bf9b062_4 e c :=
  matches_iff check_3b4c1bf9b062_4 e c
example : tests check_3b4c1bf9b062_4 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文节选
第九条（节选）　鼓励引导社会资本参与城镇生活垃圾分类活动。
鼓励事项
-/
def check_233a3a071395_9 : Rule := ⟨.encourage, "", none, "引导社会资本参与城镇生活垃圾分类活动"⟩
theorem rule_233a3a071395_9 (e : Evidence) (c : Claim) :
    review check_233a3a071395_9 e c = .matchesText ↔ applies check_233a3a071395_9 e c :=
  matches_iff check_233a3a071395_9 e c
example : tests check_233a3a071395_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文节选
第十六条（节选）　鼓励单位、家庭和个人开展家电、衣物、书籍等物品捐赠、交换以及其他循环利用活动。
鼓励事项
-/
def check_233a3a071395_16 : Rule := ⟨.encourage, "", none, "单位、家庭和个人开展家电、衣物、书籍等物品捐赠、交换以及其他循环利用活动"⟩
theorem rule_233a3a071395_16 (e : Evidence) (c : Claim) :
    review check_233a3a071395_16 e c = .matchesText ↔ applies check_233a3a071395_16 e c :=
  matches_iff check_233a3a071395_16 e c
example : tests check_233a3a071395_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文节选
第二十三条（节选）　鼓励设置智能限高、限宽设施。
鼓励事项
-/
def check_bdf1d6c99213_23 : Rule := ⟨.encourage, "", none, "设置智能限高、限宽设施"⟩
theorem rule_bdf1d6c99213_23 (e : Evidence) (c : Claim) :
    review check_bdf1d6c99213_23 e c = .matchesText ↔ applies check_bdf1d6c99213_23 e c :=
  matches_iff check_bdf1d6c99213_23 e c
example : tests check_bdf1d6c99213_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文节选
第八条（节选）　鼓励社会力量向见义勇为基金会捐赠。
鼓励事项
-/
def check_9905b1f4c055_8 : Rule := ⟨.encourage, "", none, "社会力量向见义勇为基金会捐赠"⟩
theorem rule_9905b1f4c055_8 (e : Evidence) (c : Claim) :
    review check_9905b1f4c055_8 e c = .matchesText ↔ applies check_9905b1f4c055_8 e c :=
  matches_iff check_9905b1f4c055_8 e c
example : tests check_9905b1f4c055_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文节选
第九条（节选）　鼓励国家机关、企业事业单位、社会团体或者其他组织、个人对正在实施见义勇为的人员给予援助。
鼓励事项
-/
def check_9905b1f4c055_9 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位、社会团体或者其他组织、个人对正在实施见义勇为的人员给予援助"⟩
theorem rule_9905b1f4c055_9 (e : Evidence) (c : Claim) :
    review check_9905b1f4c055_9 e c = .matchesText ↔ applies check_9905b1f4c055_9 e c :=
  matches_iff check_9905b1f4c055_9 e c
example : tests check_9905b1f4c055_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
