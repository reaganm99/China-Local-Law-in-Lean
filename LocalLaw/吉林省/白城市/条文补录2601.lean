import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《白城市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04dcb07d55dc
原文节选
第十八条（节选）　违反本条例规定，餐饮服务经营者未主动对消费者进行防止餐饮浪费提示提醒的，由市场监督管理部门责令改正，
责令事项核对
-/
def check_771c1fab33d0_18 : Rule := ⟨"违反本条例规定，餐饮服务经营者未主动对消费者进行防止餐饮浪费提示提醒的", "市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_771c1fab33d0_18 (e : Evidence) :
    review check_771c1fab33d0_18 e = .matched ↔ matched check_771c1fab33d0_18 e :=
  matched_iff check_771c1fab33d0_18 e
example : tests check_771c1fab33d0_18 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《白城市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04dcb07d55dc
原文节选
第二十条（节选）　违反本条例规定，设有食堂的单位未制定或者未实施防止餐饮浪费措施的，由市、县（市、区）人民政府指定的部门责令改正，
责令事项核对
-/
def check_771c1fab33d0_20 : Rule := ⟨"违反本条例规定，设有食堂的单位未制定或者未实施防止餐饮浪费措施的", "市、县（市、区）人民政府指定的部门", "", .unmarked, "改正"⟩
theorem rule_771c1fab33d0_20 (e : Evidence) :
    review check_771c1fab33d0_20 e = .matched ↔ matched check_771c1fab33d0_20 e :=
  matched_iff check_771c1fab33d0_20 e
example : tests check_771c1fab33d0_20 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《白城市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1c753721ed
原文节选
第二十二条（节选）　违反本条例第二十条规定，车辆进入未设有相应专用车道的城市公园，或者进入公园的车辆未按照规定的速度和路线行驶、未在指定地点停放的，由城市管理行政执法部门责令改正。
责令事项核对
-/
def check_44e3bef40776_22 : Rule := ⟨"违反本条例第二十条规定，车辆进入未设有相应专用车道的城市公园，或者进入公园的车辆未按照规定的速度和路线行驶、未在指定地点停放的", "城市管理行政执法部门", "", .unmarked, "改正"⟩
theorem rule_44e3bef40776_22 (e : Evidence) :
    review check_44e3bef40776_22 e = .matched ↔ matched check_44e3bef40776_22 e :=
  matched_iff check_44e3bef40776_22 e
example : tests check_44e3bef40776_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第二十七条（节选）　违反本条例第十五条第二款规定，工程建设项目附属绿化工程设计方案，未经批准或者未按照批准的设计方案施工的，由城市绿化行政主管部门责令停止施工，
责令事项核对
-/
def check_4759872cec30_27 : Rule := ⟨"违反本条例第十五条第二款规定，工程建设项目附属绿化工程设计方案，未经批准或者未按照批准的设计方案施工的", "城市绿化行政主管部门", "", .unmarked, "停止施工"⟩
theorem rule_4759872cec30_27 (e : Evidence) :
    review check_4759872cec30_27 e = .matched ↔ matched check_4759872cec30_27 e :=
  matched_iff check_4759872cec30_27 e
example : tests check_4759872cec30_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第二十八条（节选）　违反本条例规定，在禁牧和休牧的草原上放牧牲畜的，由市、县（市、区）人民政府草原主管部门责令停止违法行为，
责令事项核对
-/
def check_d2b66277f2e8_28 : Rule := ⟨"违反本条例规定，在禁牧和休牧的草原上放牧牲畜的", "市、县（市、区）人民政府草原主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_d2b66277f2e8_28 (e : Evidence) :
    review check_d2b66277f2e8_28 e = .matched ↔ matched check_d2b66277f2e8_28 e :=
  matched_iff check_d2b66277f2e8_28 e
example : tests check_d2b66277f2e8_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
