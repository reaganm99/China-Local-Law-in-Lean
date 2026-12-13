import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第四十条（节选）　违反本条例第十条、第二十二条规定，未开展普查或者未提出保护方案的，由上一级人民政府责令改正，
责令改正事项核对
-/
def check_541ff0189d65_40 : Rule :=
  ⟨"违反本条例第十条、第二十二条规定，未开展普查或者未提出保护方案的", "上一级人民政府", "改正", .unspecified⟩
theorem rule_541ff0189d65_40 (e : Evidence) :
    review check_541ff0189d65_40 e = .matched ↔ confirmed check_541ff0189d65_40 e :=
  matched_iff check_541ff0189d65_40 e
example : tests check_541ff0189d65_40 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第六十九条（节选）　违反本条例第四十八条第一款规定，未按规定缴纳生活垃圾处理费的，由设区的市、县（市、区）人民政府城乡生活垃圾监督管理部门责令限期缴纳，
责令限期改正事项核对
-/
def check_d29a035b8004_69 : Rule :=
  ⟨"违反本条例第四十八条第一款规定，未按规定缴纳生活垃圾处理费的", "设区的市、县（市、区）人民政府城乡生活垃圾监督管理部门", "缴纳", .deadline⟩
theorem rule_d29a035b8004_69 (e : Evidence) :
    review check_d29a035b8004_69 e = .matched ↔ confirmed check_d29a035b8004_69 e :=
  matched_iff check_d29a035b8004_69 e
example : tests check_d29a035b8004_69 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《福建省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801bc834340
原文节选
第二十一条（节选）　违反本办法第十六条规定，侵占、毁坏农业技术推广机构的房屋、试验基地、仪器设备、农业生产资料及其他财产的，由同级或上级人民政府责令归还，
责令改正事项核对
-/
def check_80597f834cfb_21 : Rule :=
  ⟨"违反本办法第十六条规定，侵占、毁坏农业技术推广机构的房屋、试验基地、仪器设备、农业生产资料及其他财产的", "同级或上级人民政府", "归还", .unspecified⟩
theorem rule_80597f834cfb_21 (e : Evidence) :
    review check_80597f834cfb_21 e = .matched ↔ confirmed check_80597f834cfb_21 e :=
  matched_iff check_80597f834cfb_21 e
example : tests check_80597f834cfb_21 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第三十五条（节选）　或乡镇（含私营、个体）矿山企业未办理、未取得安全生产条件合格证的，由劳动行政主管部门会同矿山企业主管部门责令停止生产，
责令停止事项核对
-/
def check_536d3066d874_35 : Rule :=
  ⟨"或乡镇（含私营、个体）矿山企业未办理、未取得安全生产条件合格证的", "劳动行政主管部门会同矿山企业主管部门", "停止生产", .unspecified⟩
theorem rule_536d3066d874_35 (e : Evidence) :
    review check_536d3066d874_35 e = .matched ↔ confirmed check_536d3066d874_35 e :=
  matched_iff check_536d3066d874_35 e
example : tests check_536d3066d874_35 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文节选
第三十条（节选）　国家机关工作人员违反本条例规定，妨碍工会劳动法律监督工作的，由其所在单位责令改正；
责令改正事项核对
-/
def check_65c6174df4a3_30 : Rule :=
  ⟨"国家机关工作人员违反本条例规定，妨碍工会劳动法律监督工作的", "其所在单位", "改正", .unspecified⟩
theorem rule_65c6174df4a3_30 (e : Evidence) :
    review check_65c6174df4a3_30 e = .matched ↔ confirmed check_65c6174df4a3_30 e :=
  matched_iff check_65c6174df4a3_30 e
example : tests check_65c6174df4a3_30 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第三十七条（节选）　违反本条例第十八条第一款规定，货物运输车辆超限运输的，由交通运输综合执法机构责令改正，
责令改正事项核对
-/
def check_a068e8f87dec_37 : Rule :=
  ⟨"违反本条例第十八条第一款规定，货物运输车辆超限运输的", "交通运输综合执法机构", "改正", .unspecified⟩
theorem rule_a068e8f87dec_37 (e : Evidence) :
    review check_a068e8f87dec_37 e = .matched ↔ confirmed check_a068e8f87dec_37 e :=
  matched_iff check_a068e8f87dec_37 e
example : tests check_a068e8f87dec_37 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第四十六条（节选）　违反本条例第二十条第三款规定，破坏自然岸线保护范围内的地形地貌和景观，改变自然岸线保护范围内的自然岸线属性的，由省人民政府及沿海设区的市、县（市、区）人民政府海洋与渔业行政主管部门或者其他有关部门按照各自职责责令停止违法行为，
责令停止事项核对
-/
def check_f2574a4b8563_46 : Rule :=
  ⟨"违反本条例第二十条第三款规定，破坏自然岸线保护范围内的地形地貌和景观，改变自然岸线保护范围内的自然岸线属性的", "省人民政府及沿海设区的市、县（市、区）人民政府海洋与渔业行政主管部门或者其他有关部门按照各自职责", "停止违法行为", .unspecified⟩
theorem rule_f2574a4b8563_46 (e : Evidence) :
    review check_f2574a4b8563_46 e = .matched ↔ confirmed check_f2574a4b8563_46 e :=
  matched_iff check_f2574a4b8563_46 e
example : tests check_f2574a4b8563_46 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
