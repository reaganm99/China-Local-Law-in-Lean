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

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第十六条（节选）　任何单位或者个人不得擅自改变经依法批准的山体保护规划。
普遍禁止
-/
def check_7adbee12c46d_16 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自改变经依法批准的山体保护规划", true⟩
theorem rule_7adbee12c46d_16 (xs : List Entry) :
    review check_7adbee12c46d_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7adbee12c46d_16 x :=
  witness _ _
example : tests check_7adbee12c46d_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第二十五条（节选）　乡镇人民政府、街道办事处应当组织安排护林员、网格员、城市管理执法人员对辖区内的保护山体进行日常巡查，及时发现、制止破坏山体的违法行为，报告相关行政执法部门予以查处。
乡镇和街道职责
-/
def check_7adbee12c46d_25 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织安排护林员、网格员、城市管理执法人员对辖区内的保护山体进行日常巡查，及时发现、制止破坏山体的违法行为，报告相关行政执法部门予以查处", false⟩
theorem rule_7adbee12c46d_25 (xs : List Entry) :
    review check_7adbee12c46d_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7adbee12c46d_25 x :=
  witness _ _
example : tests check_7adbee12c46d_25 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第十九条（节选）　居（村）民委员会应当派代表列席会议。
村居委员会职责
-/
def check_2c1429b4073b_19 : Rule := ⟨.committees, "居（村）民委员会", "派代表列席会议", false⟩
theorem rule_2c1429b4073b_19 (xs : List Entry) :
    review check_2c1429b4073b_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2c1429b4073b_19 x :=
  witness _ _
example : tests check_2c1429b4073b_19 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文节选
第二十八条（节选）　乡（镇）人民政府、街道办事处应当指导和支持村规民约（居民公约）对农业投入品和生活垃圾及生活污水源头减量、农业废弃物回收与利用、生活垃圾分类投放以及奖惩措施等作出规定。
乡镇和街道职责
-/
def check_2fa121d39c19_28 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "指导和支持村规民约（居民公约）对农业投入品和生活垃圾及生活污水源头减量、农业废弃物回收与利用、生活垃圾分类投放以及奖惩措施等作出规定", false⟩
theorem rule_2fa121d39c19_28 (xs : List Entry) :
    review check_2fa121d39c19_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2fa121d39c19_28 x :=
  witness _ _
example : tests check_2fa121d39c19_28 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文节选
第十二条（节选）　任何单位和个人不得收藏违法获得或者不能证明合法来源的恐龙化石。
普遍禁止
-/
def check_3641c42cccde_12 : Rule := ⟨.publicActors, "任何单位和个人", "收藏违法获得或者不能证明合法来源的恐龙化石", true⟩
theorem rule_3641c42cccde_12 (xs : List Entry) :
    review check_3641c42cccde_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3641c42cccde_12 x :=
  witness _ _
example : tests check_3641c42cccde_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照市、县（市、区）人民政府和精神文明建设工作机构的要求，做好辖区内的文明行为促进工作。
乡镇和街道职责
-/
def check_5a029a726531_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照市、县（市、区）人民政府和精神文明建设工作机构的要求，做好辖区内的文明行为促进工作", false⟩
theorem rule_5a029a726531_6 (xs : List Entry) :
    review check_5a029a726531_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5a029a726531_6 x :=
  witness _ _
example : tests check_5a029a726531_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当落实属地网格化管理责任，协助做好辖区内的燃气安全管理工作。
乡镇和街道职责
-/
def check_0a8b83b4af27_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "落实属地网格化管理责任，协助做好辖区内的燃气安全管理工作", false⟩
theorem rule_0a8b83b4af27_4 (xs : List Entry) :
    review check_0a8b83b4af27_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0a8b83b4af27_4 x :=
  witness _ _
example : tests check_0a8b83b4af27_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《十堰市绿松石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74
原文节选
第九条（节选）　任何单位或者个人不得破坏、擅自移动绿松石矿山采空危险区警示标志与管护设施。
普遍禁止
-/
def check_b0528f446874_9 : Rule := ⟨.publicActors, "任何单位或者个人", "破坏、擅自移动绿松石矿山采空危险区警示标志与管护设施", true⟩
theorem rule_b0528f446874_9 (xs : List Entry) :
    review check_b0528f446874_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b0528f446874_9 x :=
  witness _ _
example : tests check_b0528f446874_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
