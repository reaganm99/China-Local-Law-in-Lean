import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第三十四条（节选）　违反本条例第十二条第三款规定，施工单位未在施工现场显著位置公示建筑垃圾处理方案主要内容的，由城市管理主管部门责令限期改正；
限期指令核对
-/
def check_e953b6735b21_34 : Rule := ⟨"违反本条例第十二条第三款规定，施工单位未在施工现场显著位置公示建筑垃圾处理方案主要内容的", "城市管理主管部门", "", .deadline, "改正"⟩
theorem rule_e953b6735b21_34 (e : Evidence) :
    review check_e953b6735b21_34 e = .matched ↔ matched check_e953b6735b21_34 e :=
  matched_iff check_e953b6735b21_34 e
example : tests check_e953b6735b21_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第三十五条（节选）　违反本条例第十六条第二款规定，装修垃圾管理责任人未履行装修垃圾投放监督义务，或者未及时联系运输单位清运装修垃圾的，由城市管理主管部门责令限期改正；
限期指令核对
-/
def check_e953b6735b21_35 : Rule := ⟨"违反本条例第十六条第二款规定，装修垃圾管理责任人未履行装修垃圾投放监督义务，或者未及时联系运输单位清运装修垃圾的", "城市管理主管部门", "", .deadline, "改正"⟩
theorem rule_e953b6735b21_35 (e : Evidence) :
    review check_e953b6735b21_35 e = .matched ↔ matched check_e953b6735b21_35 e :=
  matched_iff check_e953b6735b21_35 e
example : tests check_e953b6735b21_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第三十六条（节选）　违反本条例第十八条第二款第四项规定，运输车辆驶出工地前未进行清洗，车轮带泥、车体挂泥上路行驶的，由城市管理主管部门责令改正；
责令事项核对
-/
def check_e953b6735b21_36 : Rule := ⟨"违反本条例第十八条第二款第四项规定，运输车辆驶出工地前未进行清洗，车轮带泥、车体挂泥上路行驶的", "城市管理主管部门", "", .unmarked, "改正"⟩
theorem rule_e953b6735b21_36 (e : Evidence) :
    review check_e953b6735b21_36 e = .matched ↔ matched check_e953b6735b21_36 e :=
  matched_iff check_e953b6735b21_36 e
example : tests check_e953b6735b21_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第三十九条（节选）　违反本条例第十八条第八项规定，侵占、移动、损毁长港河管理范围内里程碑、界碑、界桩、标示牌等设施的，由水行政主管部门责令限期恢复原状，
限期指令核对
-/
def check_749cfb72197b_39 : Rule := ⟨"违反本条例第十八条第八项规定，侵占、移动、损毁长港河管理范围内里程碑、界碑、界桩、标示牌等设施的", "水行政主管部门", "", .deadline, "恢复原状"⟩
theorem rule_749cfb72197b_39 (e : Evidence) :
    review check_749cfb72197b_39 e = .matched ↔ matched check_749cfb72197b_39 e :=
  matched_iff check_749cfb72197b_39 e
example : tests check_749cfb72197b_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《鄂州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0
原文节选
第二十七条（节选）　违反本条例第二十条规定，在禁止的时段和区域露天烧烤食品或者为露天烧烤食品提供场地的，由城市管理主管部门责令改正，
责令事项核对
-/
def check_641d34ee6e63_27 : Rule := ⟨"违反本条例第二十条规定，在禁止的时段和区域露天烧烤食品或者为露天烧烤食品提供场地的", "城市管理主管部门", "", .unmarked, "改正"⟩
theorem rule_641d34ee6e63_27 (e : Evidence) :
    review check_641d34ee6e63_27 e = .matched ↔ matched check_641d34ee6e63_27 e :=
  matched_iff check_641d34ee6e63_27 e
example : tests check_641d34ee6e63_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
