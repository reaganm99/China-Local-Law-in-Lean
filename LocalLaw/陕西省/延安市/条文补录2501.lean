import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第四十六条（节选）　城市在建工地、拆迁工地、待建工地，应当按照国家、本省有关文明工地的要求进行管理，
行动与明示依据核对
-/
def check_acb4bdf41d93_46 : Rule := ⟨"城市在建工地、拆迁工地、待建工地，", .reference, "按照国家、本省有关文明工地的要求", "进行管理"⟩
theorem rule_acb4bdf41d93_46 (e : Evidence) :
    review check_acb4bdf41d93_46 e = .met ↔ fulfilled check_acb4bdf41d93_46 e :=
  met_iff check_acb4bdf41d93_46 e
example : tests check_acb4bdf41d93_46 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第六十条（节选）　实行生活垃圾分类制度的区域，产生生活垃圾的单位、家庭和个人应当依法履行生活垃圾源头减量和分类投放义务，
行动合法性核对
-/
def check_acb4bdf41d93_60 : Rule := ⟨"实行生活垃圾分类制度的区域，产生生活垃圾的单位、家庭和个人", .lawful, "依法", "履行生活垃圾源头减量和分类投放义务"⟩
theorem rule_acb4bdf41d93_60 (e : Evidence) :
    review check_acb4bdf41d93_60 e = .met ↔ fulfilled check_acb4bdf41d93_60 e :=
  met_iff check_acb4bdf41d93_60 e
example : tests check_acb4bdf41d93_60 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第二十条（节选）　市、县（市、区）自然资源主管部门、乡（镇）人民政府应当依法将革命旧址保护纳入城乡控制性详细规划和修建性详细规划。
行动合法性核对
-/
def check_424ec1f04578_20 : Rule := ⟨"市、县（市、区）自然资源主管部门、乡（镇）人民政府", .lawful, "依法", "将革命旧址保护纳入城乡控制性详细规划和修建性详细规划"⟩
theorem rule_424ec1f04578_20 (e : Evidence) :
    review check_424ec1f04578_20 e = .met ↔ fulfilled check_424ec1f04578_20 e :=
  met_iff check_424ec1f04578_20 e
example : tests check_424ec1f04578_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第四十三条（节选）　各级人民政府、县级以上负有革命旧址保护监管职责的部门和机构的公职人员，在革命旧址保护管理工作中滥用职权、玩忽职守、徇私舞弊的，应当依法给予政务处分。
行动合法性核对
-/
def check_424ec1f04578_43 : Rule := ⟨"各级人民政府、县级以上负有革命旧址保护监管职责的部门和机构的公职人员，在革命旧址保护管理工作中滥用职权、玩忽职守、徇私舞弊的，", .lawful, "依法", "给予政务处分"⟩
theorem rule_424ec1f04578_43 (e : Evidence) :
    review check_424ec1f04578_43 e = .met ↔ fulfilled check_424ec1f04578_43 e :=
  met_iff check_424ec1f04578_43 e
example : tests check_424ec1f04578_43 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第三十九条（节选）　红白理事会、道德评议会、禁毒禁赌会、社区居民议事会等群众组织应当积极开展新时代文明实践活动，
办理程度核对
-/
def check_ba56def81081_39 : Rule := ⟨"红白理事会、道德评议会、禁毒禁赌会、社区居民议事会等群众组织", .quality, "积极", "开展新时代文明实践活动"⟩
theorem rule_ba56def81081_39 (e : Evidence) :
    review check_ba56def81081_39 e = .met ↔ fulfilled check_ba56def81081_39 e :=
  met_iff check_ba56def81081_39 e
example : tests check_ba56def81081_39 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第二十八条（节选）　市、县（市、区）人民政府市场监督管理、农业农村等部门应当根据各自职责开展线上线下一体化执法，
行动与明示依据核对
-/
def check_3cef652fa6bf_28 : Rule := ⟨"市、县（市、区）人民政府市场监督管理、农业农村等部门", .reference, "根据各自职责", "开展线上线下一体化执法"⟩
theorem rule_3cef652fa6bf_28 (e : Evidence) :
    review check_3cef652fa6bf_28 e = .met ↔ fulfilled check_3cef652fa6bf_28 e :=
  met_iff check_3cef652fa6bf_28 e
example : tests check_3cef652fa6bf_28 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《延安市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161
原文节选
第十六条（节选）　保护修缮魏长城应当依法办理文物保护工程审批手续，
行动合法性核对
-/
def check_e7cd2e14b1ae_16 : Rule := ⟨"保护修缮魏长城", .lawful, "依法", "办理文物保护工程审批手续"⟩
theorem rule_e7cd2e14b1ae_16 (e : Evidence) :
    review check_e7cd2e14b1ae_16 e = .met ↔ fulfilled check_e7cd2e14b1ae_16 e :=
  met_iff check_e7cd2e14b1ae_16 e
example : tests check_e7cd2e14b1ae_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
