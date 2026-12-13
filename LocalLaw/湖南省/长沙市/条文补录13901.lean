import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第十三条（节选）　岳麓山、小西门、天心阁、潮宗街、开福寺等历史文化风貌保护区的保护范围、重点保护内容由市人民政府依据已批准的城市总体规划公布。
指定主体实际经办的核对
-/
def check_8cd18d6a2722_13 : Rule :=
  ⟨"岳麓山、小西门、天心阁、潮宗街、开福寺等历史文化风貌保护区的保护范围、重点保护内容由", "市人民政府", "依据已批准的城市总体规划公布", .routine⟩
theorem rule_8cd18d6a2722_13 (e : Evidence) :
    completed check_8cd18d6a2722_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_8cd18d6a2722_13.scope = .yes ∧
    e.identity check_8cd18d6a2722_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8cd18d6a2722_13.office check_8cd18d6a2722_13.task = .yes ∧
    e.recorded check_8cd18d6a2722_13.office check_8cd18d6a2722_13.task = .yes ∧ routeCheck check_8cd18d6a2722_13.route e = .yes :=
  completed_iff check_8cd18d6a2722_13 e
example : tests check_8cd18d6a2722_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第二十八条（节选）　市人民政府推动与株洲市、湘潭市人民政府建立机动车和非道路移动机械排放污染防治协作机制，按照统一标准、统一监测、统一防治措施的要求，开展联合防治。
指定主体实际经办的核对
-/
def check_007f4facfc71_28 : Rule :=
  ⟨"市人民政府推动与株洲市、湘潭市人民政府", "市人民政府推动与株洲市、湘潭市人民政府", "建立机动车和非道路移动机械排放污染防治协作机制，按照统一标准、统一监测、统一防治措施的要求，开展联合防治", .routine⟩
theorem rule_007f4facfc71_28 (e : Evidence) :
    completed check_007f4facfc71_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_007f4facfc71_28.scope = .yes ∧
    e.identity check_007f4facfc71_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_007f4facfc71_28.office check_007f4facfc71_28.task = .yes ∧
    e.recorded check_007f4facfc71_28.office check_007f4facfc71_28.task = .yes ∧ routeCheck check_007f4facfc71_28.route e = .yes :=
  completed_iff check_007f4facfc71_28 e
example : tests check_007f4facfc71_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第四条（节选）　市、区县（市）人民政府对本行政区域的水环境质量负责。
指定主体实际经办的核对
-/
def check_4f541893adba_4 : Rule :=
  ⟨"市、区县（市）人民政府", "市、区县（市）人民政府", "对本行政区域的水环境质量负责", .routine⟩
theorem rule_4f541893adba_4 (e : Evidence) :
    completed check_4f541893adba_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_4f541893adba_4.scope = .yes ∧
    e.identity check_4f541893adba_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4f541893adba_4.office check_4f541893adba_4.task = .yes ∧
    e.recorded check_4f541893adba_4.office check_4f541893adba_4.task = .yes ∧ routeCheck check_4f541893adba_4.route e = .yes :=
  completed_iff check_4f541893adba_4 e
example : tests check_4f541893adba_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《长沙市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86dcfe4208db
原文节选
第三十三条（节选）　长沙市及浏阳市、宁乡市人民政府按照规定对生产企业自愿有序退出、整合兼并给予政策等支持。
指定主体实际经办的核对
-/
def check_414fb8b19e32_33 : Rule :=
  ⟨"长沙市及浏阳市、宁乡市人民政府", "长沙市及浏阳市、宁乡市人民政府", "按照规定对生产企业自愿有序退出、整合兼并给予政策等支持", .routine⟩
theorem rule_414fb8b19e32_33 (e : Evidence) :
    completed check_414fb8b19e32_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_414fb8b19e32_33.scope = .yes ∧
    e.identity check_414fb8b19e32_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_414fb8b19e32_33.office check_414fb8b19e32_33.task = .yes ∧
    e.recorded check_414fb8b19e32_33.office check_414fb8b19e32_33.task = .yes ∧ routeCheck check_414fb8b19e32_33.route e = .yes :=
  completed_iff check_414fb8b19e32_33 e
example : tests check_414fb8b19e32_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《长沙市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86dcfe4208db
原文节选
第三十七条（节选）　对保护、传承浏阳花炮制作技艺的生产企业和保护单位，由政府予以重点扶持。
指定主体实际经办的核对
-/
def check_414fb8b19e32_37 : Rule :=
  ⟨"对保护、传承浏阳花炮制作技艺的生产企业和保护单位，由", "政府", "予以重点扶持", .routine⟩
theorem rule_414fb8b19e32_37 (e : Evidence) :
    completed check_414fb8b19e32_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_414fb8b19e32_37.scope = .yes ∧
    e.identity check_414fb8b19e32_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_414fb8b19e32_37.office check_414fb8b19e32_37.task = .yes ∧
    e.recorded check_414fb8b19e32_37.office check_414fb8b19e32_37.task = .yes ∧ routeCheck check_414fb8b19e32_37.route e = .yes :=
  completed_iff check_414fb8b19e32_37 e
example : tests check_414fb8b19e32_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
