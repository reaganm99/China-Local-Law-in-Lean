import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《西藏自治区人民代表大会常务委员会专项工作评议条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fef72b402e
原文节选
第五条（节选）　专项工作评议由自治区人民代表大会常务委员会领导，常务委员会主任会议组织实施。
明列经办方与办理记录
-/
def check_015693da6be6_5 : Rule :=
  ⟨"专项工作评议", "自治区人民代表大会常务委员会", .listed, "领导，常务委员会主任会议组织实施"⟩
theorem rule_015693da6be6_5 (e : Evidence) :
    recorded check_015693da6be6_5 e = true ↔ e.inScope check_015693da6be6_5.context = true ∧
      e.sameMatter = true ∧ required check_015693da6be6_5 e :=
  recorded_iff check_015693da6be6_5 e
example : tests check_015693da6be6_5 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第五十九条（节选）　自治区人民代表大会选举产生的自治区人民代表大会常务委员会主任、副主任、秘书长、委员，自治区人民政府主席、副主席，自治区监察委员会主任，自治区高级人民法院院长，自治区人民检察院检察长，自治区出席全国人民代表大会的代表，通过的自治区人民代表大会专门委员会组成人员，由主席团发布自治区人民代表大会公告予以公布。
明列经办方与办理记录
-/
def check_e0f536742ce6_59 : Rule :=
  ⟨"自治区人民代表大会选举产生的自治区人民代表大会常务委员会主任、副主任、秘书长、委员，自治区人民政府主席、副主席，自治区监察委员会主任，自治区高级人民法院院长，自治区人民检察院检察长，自治区出席全国人民代表大会的代表，通过的自治区人民代表大会专门委员会组成人员，", "主席团", .listed, "发布自治区人民代表大会公告予以公布"⟩
theorem rule_e0f536742ce6_59 (e : Evidence) :
    recorded check_e0f536742ce6_59 e = true ↔ e.inScope check_e0f536742ce6_59.context = true ∧
      e.sameMatter = true ∧ required check_e0f536742ce6_59 e :=
  recorded_iff check_e0f536742ce6_59 e
example : tests check_e0f536742ce6_59 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第六十六条（节选）　利用公共资源建设的国家4A级（含4A）以上旅游景区(点)，由自治区人民政府价格主管部门实行政府指导价。
明列经办方与办理记录
-/
def check_88912db05c36_66 : Rule :=
  ⟨"利用公共资源建设的国家4A级（含4A）以上旅游景区(点)，", "自治区人民政府价格主管部门", .listed, "实行政府指导价"⟩
theorem rule_88912db05c36_66 (e : Evidence) :
    recorded check_88912db05c36_66 e = true ↔ e.inScope check_88912db05c36_66.context = true ∧
      e.sameMatter = true ∧ required check_88912db05c36_66 e :=
  recorded_iff check_88912db05c36_66 e
example : tests check_88912db05c36_66 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第五条（节选）　村民委员会的选举工作由自治区人民政府统一部署，受县(市、区)、乡、民族乡、镇人民政府和民政部门指导。
明列经办方与办理记录
-/
def check_86caae73d734_5 : Rule :=
  ⟨"村民委员会的选举工作", "自治区人民政府", .listed, "统一部署，受县(市、区)、乡、民族乡、镇人民政府和民政部门指导"⟩
theorem rule_86caae73d734_5 (e : Evidence) :
    recorded check_86caae73d734_5 e = true ↔ e.inScope check_86caae73d734_5.context = true ∧
      e.sameMatter = true ∧ required check_86caae73d734_5 e :=
  recorded_iff check_86caae73d734_5 e
example : tests check_86caae73d734_5 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第六条（节选）　村民委员会选举经费，由自治区、县(市、区)人民政府予以解决。
明列经办方与办理记录
-/
def check_86caae73d734_6 : Rule :=
  ⟨"村民委员会选举经费，", "自治区、县(市、区)人民政府", .listed, "予以解决"⟩
theorem rule_86caae73d734_6 (e : Evidence) :
    recorded check_86caae73d734_6 e = true ↔ e.inScope check_86caae73d734_6.context = true ∧
      e.sameMatter = true ∧ required check_86caae73d734_6 e :=
  recorded_iff check_86caae73d734_6 e
example : tests check_86caae73d734_6 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第二十九条（节选）　职工代表大会闭会期间，除本条例规定确需提交职工代表大会审议决定的事项外，其他需要临时决定的重要问题，由企事业单位工会委员会召集职工代表团（组）长和专门委员会或者专门小组负责人组成的联席会议协商处理，并应提请下一次职工代表大会确认。
明列经办方与办理记录
-/
def check_573444d651a1_29 : Rule :=
  ⟨"职工代表大会闭会期间，除本条例规定确需提交职工代表大会审议决定的事项外，其他需要临时决定的重要问题，", "企事业单位工会委员会", .listed, "召集职工代表团（组）长和专门委员会或者专门小组负责人组成的联席会议协商处理，并应提请下一次职工代表大会确认"⟩
theorem rule_573444d651a1_29 (e : Evidence) :
    recorded check_573444d651a1_29 e = true ↔ e.inScope check_573444d651a1_29.context = true ∧
      e.sameMatter = true ∧ required check_573444d651a1_29 e :=
  recorded_iff check_573444d651a1_29 e
example : tests check_573444d651a1_29 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
