import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文节选
第四条（节选）　村（居）民委员会应当协助镇人民政府（街道办事处）开展市容环境卫生日常管理工作，动员村（居）民参加市容环境卫生的治理和维护工作。
村居委员会职责
-/
def check_e05c9160648f_4 : Rule := ⟨.committees, "村（居）民委员会", "协助镇人民政府（街道办事处）开展市容环境卫生日常管理工作，动员村（居）民参加市容环境卫生的治理和维护工作", false⟩
theorem rule_e05c9160648f_4 (xs : List Entry) :
    review check_e05c9160648f_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e05c9160648f_4 x :=
  witness _ _
example : tests check_e05c9160648f_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《汕头市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d
原文节选
第十条（节选）　任何组织和个人不得破坏、侵占潮剧保护传承相关设施。
普遍禁止
-/
def check_9eb90714e863_10 : Rule := ⟨.publicActors, "任何组织和个人", "破坏、侵占潮剧保护传承相关设施", true⟩
theorem rule_9eb90714e863_10 (xs : List Entry) :
    review check_9eb90714e863_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9eb90714e863_10 x :=
  witness _ _
example : tests check_9eb90714e863_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第二十条（节选）　任何单位和个人不得擅自增加被架空电力线路跨越的房屋的原有高度。
普遍禁止
-/
def check_efe8b96558f0_20 : Rule := ⟨.publicActors, "任何单位和个人", "擅自增加被架空电力线路跨越的房屋的原有高度", true⟩
theorem rule_efe8b96558f0_20 (xs : List Entry) :
    review check_efe8b96558f0_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_efe8b96558f0_20 x :=
  witness _ _
example : tests check_efe8b96558f0_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《汕头市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4e57e3335c5
原文节选
第四条（节选）　村（居）民委员会应当协助本市各级人民政府做好烟花爆竹的安全管理工作。
村居委员会职责
-/
def check_e5b85123e41a_4 : Rule := ⟨.committees, "村（居）民委员会", "协助本市各级人民政府做好烟花爆竹的安全管理工作", false⟩
theorem rule_e5b85123e41a_4 (xs : List Entry) :
    review check_e5b85123e41a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e5b85123e41a_4 x :=
  witness _ _
example : tests check_e5b85123e41a_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当支持和帮助本辖区青年志愿服务活动的开展。
乡镇和街道职责
-/
def check_5c67d4ab7ea2_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "支持和帮助本辖区青年志愿服务活动的开展", false⟩
theorem rule_5c67d4ab7ea2_4 (xs : List Entry) :
    review check_5c67d4ab7ea2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5c67d4ab7ea2_4 x :=
  witness _ _
example : tests check_5c67d4ab7ea2_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
