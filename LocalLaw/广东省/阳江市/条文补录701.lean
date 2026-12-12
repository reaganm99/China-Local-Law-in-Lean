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

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第五十八条（节选）　各级人民政府及其相关部门应当按照各自职责加强本市地方性法规实施过程中的普法宣传教育工作，完善地方性法规的配套制度和实施措施。
各级职责
-/
def check_39c4f781ddd1_58 : Rule := ⟨.localLevels, "各级人民政府及其相关部门", "按照各自职责加强本市地方性法规实施过程中的普法宣传教育工作，完善地方性法规的配套制度和实施措施", false⟩
theorem rule_39c4f781ddd1_58 (xs : List Entry) :
    review check_39c4f781ddd1_58 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39c4f781ddd1_58 x :=
  witness _ _
example : tests check_39c4f781ddd1_58 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《阳江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3
原文节选
第十三条（节选）　县级以上人民政府城市环境卫生主管部门应当公布相应的时间段、收集点以及预约联系方式。
县级以上职责
-/
def check_adb7afb56c52_13 : Rule := ⟨.countyUp, "县级以上人民政府城市环境卫生主管部门", "公布相应的时间段、收集点以及预约联系方式", false⟩
theorem rule_adb7afb56c52_13 (xs : List Entry) :
    review check_adb7afb56c52_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_adb7afb56c52_13 x :=
  witness _ _
example : tests check_adb7afb56c52_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《阳江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8
原文节选
第四条（节选）　村（居）民委员会应当协助县级以上人民政府有关主管部门和镇人民政府、街道办事处开展扬尘污染防治工作。
村居委员会职责
-/
def check_d72094e7abe1_4 : Rule := ⟨.committees, "村（居）民委员会", "协助县级以上人民政府有关主管部门和镇人民政府、街道办事处开展扬尘污染防治工作", false⟩
theorem rule_d72094e7abe1_4 (xs : List Entry) :
    review check_d72094e7abe1_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d72094e7abe1_4 x :=
  witness _ _
example : tests check_d72094e7abe1_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《阳江市水产养殖尾水污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194ded876aa037b
原文节选
第十四条（节选）　县级以上人民政府渔业主管部门应当会同生态环境主管部门加强督促水产养殖生产者按照规定进行水产养殖尾水处理，实现水产养殖尾水资源化利用和达标排放。
县级以上职责
-/
def check_9c88f3b46281_14 : Rule := ⟨.countyUp, "县级以上人民政府渔业主管部门", "会同生态环境主管部门加强督促水产养殖生产者按照规定进行水产养殖尾水处理，实现水产养殖尾水资源化利用和达标排放", false⟩
theorem rule_9c88f3b46281_14 (xs : List Entry) :
    review check_9c88f3b46281_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9c88f3b46281_14 x :=
  witness _ _
example : tests check_9c88f3b46281_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《阳江市漠阳江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946
原文节选
第十条（节选）　县级以上人民政府生态环境主管部门应当向社会公布举报电话、电子邮箱、通信地址等，明确受理范围和职责。
县级以上职责
-/
def check_324fa73f4996_10 : Rule := ⟨.countyUp, "县级以上人民政府生态环境主管部门", "向社会公布举报电话、电子邮箱、通信地址等，明确受理范围和职责", false⟩
theorem rule_324fa73f4996_10 (xs : List Entry) :
    review check_324fa73f4996_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_324fa73f4996_10 x :=
  witness _ _
example : tests check_324fa73f4996_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
