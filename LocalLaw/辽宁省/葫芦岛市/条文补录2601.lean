import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文节选
第三十五条（节选）　违反本条例第二十九条第一款规定，擅自在人行道路和城市道路红线与建筑红线之间、广场等公共区域划设停车泊位的，由城市管理部门责令停止违法行为，
责令事项核对
-/
def check_5ddcb8b48d9d_35 : Rule := ⟨"违反本条例第二十九条第一款规定，擅自在人行道路和城市道路红线与建筑红线之间、广场等公共区域划设停车泊位的", "城市管理部门", "", .unmarked, "停止违法行为"⟩
theorem rule_5ddcb8b48d9d_35 (e : Evidence) :
    review check_5ddcb8b48d9d_35 e = .matched ↔ matched check_5ddcb8b48d9d_35 e :=
  matched_iff check_5ddcb8b48d9d_35 e
example : tests check_5ddcb8b48d9d_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第三十条（节选）　违反本条例第十六条第一款规定，擅自将应当火化的遗体土葬的，由民政部门责令限期改正；
限期指令核对
-/
def check_2973d5493536_30 : Rule := ⟨"违反本条例第十六条第一款规定，擅自将应当火化的遗体土葬的", "民政部门", "", .deadline, "改正"⟩
theorem rule_2973d5493536_30 (e : Evidence) :
    review check_2973d5493536_30 e = .matched ↔ matched check_2973d5493536_30 e :=
  matched_iff check_2973d5493536_30 e
example : tests check_2973d5493536_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第三十四条（节选）　违反本条例第二十五条第一款规定，殡葬服务机构未将服务项目、收费标准等公示的，由民政部门责令限期改正；
限期指令核对
-/
def check_2973d5493536_34 : Rule := ⟨"违反本条例第二十五条第一款规定，殡葬服务机构未将服务项目、收费标准等公示的", "民政部门", "", .deadline, "改正"⟩
theorem rule_2973d5493536_34 (e : Evidence) :
    review check_2973d5493536_34 e = .matched ↔ matched check_2973d5493536_34 e :=
  matched_iff check_2973d5493536_34 e
example : tests check_2973d5493536_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第三十三条（节选）　违反本条例第十八条第二款规定，畜禽养殖专业户、散养户未配套建设相应污染防治配套设施的，由生态环境主管部门责令限期改正；
限期指令核对
-/
def check_52fbd9d273eb_33 : Rule := ⟨"违反本条例第十八条第二款规定，畜禽养殖专业户、散养户未配套建设相应污染防治配套设施的", "生态环境主管部门", "", .deadline, "改正"⟩
theorem rule_52fbd9d273eb_33 (e : Evidence) :
    review check_52fbd9d273eb_33 e = .matched ↔ matched check_52fbd9d273eb_33 e :=
  matched_iff check_52fbd9d273eb_33 e
example : tests check_52fbd9d273eb_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
