import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第四十六条（节选）　建设单位未按要求对绿地平面图进行公示的，由市、县（市）、上街区城市园林绿化行政主管部门责令限期改正；
限期指令核对
-/
def check_69f5f8104f3f_46 : Rule := ⟨"建设单位未按要求对绿地平面图进行公示的", "市、县（市）、上街区城市园林绿化行政主管部门", "", .deadline, "改正"⟩
theorem rule_69f5f8104f3f_46 (e : Evidence) :
    review check_69f5f8104f3f_46 e = .matched ↔ matched check_69f5f8104f3f_46 e :=
  matched_iff check_69f5f8104f3f_46 e
example : tests check_69f5f8104f3f_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第四十五条（节选）　房地产开发企业不按规定使用商品房预售款项的，由房地产市场行政主管部门责令限期纠正，
限期指令核对
-/
def check_1f60d6f30c91_45 : Rule := ⟨"房地产开发企业不按规定使用商品房预售款项的", "房地产市场行政主管部门", "", .deadline, "纠正"⟩
theorem rule_1f60d6f30c91_45 (e : Evidence) :
    review check_1f60d6f30c91_45 e = .matched ↔ matched check_1f60d6f30c91_45 e :=
  matched_iff check_1f60d6f30c91_45 e
example : tests check_1f60d6f30c91_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第四十四条（节选）　违反本条例第二十九条规定，施工劳务单位承揽主要建筑材料和周转材料的采购、大中型机械设备租用等非劳务作业业务的，由城乡建设行政主管部门责令改正，
责令事项核对
-/
def check_3cff60a6dfe5_44 : Rule := ⟨"违反本条例第二十九条规定，施工劳务单位承揽主要建筑材料和周转材料的采购、大中型机械设备租用等非劳务作业业务的", "城乡建设行政主管部门", "", .unmarked, "改正"⟩
theorem rule_3cff60a6dfe5_44 (e : Evidence) :
    review check_3cff60a6dfe5_44 e = .matched ↔ matched check_3cff60a6dfe5_44 e :=
  matched_iff check_3cff60a6dfe5_44 e
example : tests check_3cff60a6dfe5_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第三十二条（节选）　墓穴占地面积超过规定标准的，由民政部门责令限期改正，
限期指令核对
-/
def check_4793a41b5594_32 : Rule := ⟨"墓穴占地面积超过规定标准的", "民政部门", "", .deadline, "改正"⟩
theorem rule_4793a41b5594_32 (e : Evidence) :
    review check_4793a41b5594_32 e = .matched ↔ matched check_4793a41b5594_32 e :=
  matched_iff check_4793a41b5594_32 e
example : tests check_4793a41b5594_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第三十三条（节选）　建立、恢复宗族墓地或者将骨灰装棺土葬的，由民政部门责令限期改正。
限期指令核对
-/
def check_4793a41b5594_33 : Rule := ⟨"建立、恢复宗族墓地或者将骨灰装棺土葬的", "民政部门", "", .deadline, "改正"⟩
theorem rule_4793a41b5594_33 (e : Evidence) :
    review check_4793a41b5594_33 e = .matched ↔ matched check_4793a41b5594_33 e :=
  matched_iff check_4793a41b5594_33 e
example : tests check_4793a41b5594_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第三十五条（节选）　市林业行政主管部门和有关县（市）、区人民政府未按照生态林年度建设计划完成造林任务的，由市人民政府责令限期纠正，
限期指令核对
-/
def check_ffd240a1b87f_35 : Rule := ⟨"市林业行政主管部门和有关县（市）、区人民政府未按照生态林年度建设计划完成造林任务的", "市人民政府", "", .deadline, "纠正"⟩
theorem rule_ffd240a1b87f_35 (e : Evidence) :
    review check_ffd240a1b87f_35 e = .matched ↔ matched check_ffd240a1b87f_35 e :=
  matched_iff check_ffd240a1b87f_35 e
example : tests check_ffd240a1b87f_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
