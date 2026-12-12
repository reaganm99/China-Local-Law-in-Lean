import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文节选
第二十八条（节选）　违反本条例第二十条第二款规定，拆除公共体育设施没有先行择地新建偿还的，由体育行政部门责令限期改正。
限期指令核对
-/
def check_9caed8fef630_28 : Rule := ⟨"违反本条例第二十条第二款规定，拆除公共体育设施没有先行择地新建偿还的", "体育行政部门", "", .deadline, "改正"⟩
theorem rule_9caed8fef630_28 (e : Evidence) :
    review check_9caed8fef630_28 e = .matched ↔ matched check_9caed8fef630_28 e :=
  matched_iff check_9caed8fef630_28 e
example : tests check_9caed8fef630_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第六十四条（节选）　建设单位未按照规定在施工现场对外公示建设工程规划许可等事项的，由城乡规划主管部门责令限期改正；
限期指令核对
-/
def check_74a9f6ad62ef_64 : Rule := ⟨"建设单位未按照规定在施工现场对外公示建设工程规划许可等事项的", "城乡规划主管部门", "", .deadline, "改正"⟩
theorem rule_74a9f6ad62ef_64 (e : Evidence) :
    review check_74a9f6ad62ef_64 e = .matched ↔ matched check_74a9f6ad62ef_64 e :=
  matched_iff check_74a9f6ad62ef_64 e
example : tests check_74a9f6ad62ef_64 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第六十五条（节选）　建设单位在建设工程开工前未按照规定通知城乡规划主管部门进行现场核验的，由建设工程所在地市、县（市）城乡规划主管部门责令限期改正，
限期指令核对
-/
def check_74a9f6ad62ef_65 : Rule := ⟨"建设单位在建设工程开工前未按照规定通知城乡规划主管部门进行现场核验的", "建设工程所在地市、县（市）城乡规划主管部门", "", .deadline, "改正"⟩
theorem rule_74a9f6ad62ef_65 (e : Evidence) :
    review check_74a9f6ad62ef_65 e = .matched ↔ matched check_74a9f6ad62ef_65 e :=
  matched_iff check_74a9f6ad62ef_65 e
example : tests check_74a9f6ad62ef_65 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第六十八条（节选）　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设，尚可采取改正措施消除对规划实施的影响的，由建设工程所在地市、县（市）城乡规划主管部门责令停止建设，
责令事项核对
-/
def check_74a9f6ad62ef_68 : Rule := ⟨"未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设，尚可采取改正措施消除对规划实施的影响的", "建设工程所在地市、县（市）城乡规划主管部门", "", .unmarked, "停止建设"⟩
theorem rule_74a9f6ad62ef_68 (e : Evidence) :
    review check_74a9f6ad62ef_68 e = .matched ↔ matched check_74a9f6ad62ef_68 e :=
  matched_iff check_74a9f6ad62ef_68 e
example : tests check_74a9f6ad62ef_68 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第五十三条（节选）　单位和个人违反本条例规定，擅自侵占、挪用城市规划确定的城市公共汽车、电车设施用地的，由交通运输行政主管部门责令停止违法行为。
责令事项核对
-/
def check_b5fb1aad4ce3_53 : Rule := ⟨"单位和个人违反本条例规定，擅自侵占、挪用城市规划确定的城市公共汽车、电车设施用地的", "交通运输行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_b5fb1aad4ce3_53 (e : Evidence) :
    review check_b5fb1aad4ce3_53 e = .matched ↔ matched check_b5fb1aad4ce3_53 e :=
  matched_iff check_b5fb1aad4ce3_53 e
example : tests check_b5fb1aad4ce3_53 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第五十四条（节选）　单位和个人违反本条例规定，未取得经营权擅自从事营运活动的，由交通运输行政主管部门责令停止违法行为，
责令事项核对
-/
def check_b5fb1aad4ce3_54 : Rule := ⟨"单位和个人违反本条例规定，未取得经营权擅自从事营运活动的", "交通运输行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_b5fb1aad4ce3_54 (e : Evidence) :
    review check_b5fb1aad4ce3_54 e = .matched ↔ matched check_b5fb1aad4ce3_54 e :=
  matched_iff check_b5fb1aad4ce3_54 e
example : tests check_b5fb1aad4ce3_54 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第五十六条（节选）　单位和个人违反本条例规定，使用伪造、出租或者串用《经营许可证》、《线路（航线）许可证》和《营运证》的，由交通运输行政主管部门责令限期改正，
限期指令核对
-/
def check_b5fb1aad4ce3_56 : Rule := ⟨"单位和个人违反本条例规定，使用伪造、出租或者串用《经营许可证》、《线路（航线）许可证》和《营运证》的", "交通运输行政主管部门", "", .deadline, "改正"⟩
theorem rule_b5fb1aad4ce3_56 (e : Evidence) :
    review check_b5fb1aad4ce3_56 e = .matched ↔ matched check_b5fb1aad4ce3_56 e :=
  matched_iff check_b5fb1aad4ce3_56 e
example : tests check_b5fb1aad4ce3_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第六十三条（节选）　安全员、驾驶员违反本条例规定，未在每日出车前、运行中和收车后对车辆进行安全检查，未做好安全检查记录，发现问题未及时报告的，由交通运输行政主管部门责令改正，
责令事项核对
-/
def check_b5fb1aad4ce3_63 : Rule := ⟨"安全员、驾驶员违反本条例规定，未在每日出车前、运行中和收车后对车辆进行安全检查，未做好安全检查记录，发现问题未及时报告的", "交通运输行政主管部门", "", .unmarked, "改正"⟩
theorem rule_b5fb1aad4ce3_63 (e : Evidence) :
    review check_b5fb1aad4ce3_63 e = .matched ↔ matched check_b5fb1aad4ce3_63 e :=
  matched_iff check_b5fb1aad4ce3_63 e
example : tests check_b5fb1aad4ce3_63 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第六十四条（节选）　公共汽车、电车站亭和站牌实施市场化运作的设置人以及轮渡经营企业，违反本条例规定，未按照规定对公共汽车、电车站亭、站牌及轮渡码头进行管护，或者发现损坏未及时修复的，由交通运输行政主管部门责令改正，
责令事项核对
-/
def check_b5fb1aad4ce3_64 : Rule := ⟨"公共汽车、电车站亭和站牌实施市场化运作的设置人以及轮渡经营企业，违反本条例规定，未按照规定对公共汽车、电车站亭、站牌及轮渡码头进行管护，或者发现损坏未及时修复的", "交通运输行政主管部门", "", .unmarked, "改正"⟩
theorem rule_b5fb1aad4ce3_64 (e : Evidence) :
    review check_b5fb1aad4ce3_64 e = .matched ↔ matched check_b5fb1aad4ce3_64 e :=
  matched_iff check_b5fb1aad4ce3_64 e
example : tests check_b5fb1aad4ce3_64 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第六十六条（节选）　交通运输行政主管部门及其工作人员，违反本条例规定的，由具有行政处分权的部门责令改正；
责令事项核对
-/
def check_b5fb1aad4ce3_66 : Rule := ⟨"交通运输行政主管部门及其工作人员，违反本条例规定的", "具有行政处分权的部门", "", .unmarked, "改正"⟩
theorem rule_b5fb1aad4ce3_66 (e : Evidence) :
    review check_b5fb1aad4ce3_66 e = .matched ↔ matched check_b5fb1aad4ce3_66 e :=
  matched_iff check_b5fb1aad4ce3_66 e
example : tests check_b5fb1aad4ce3_66 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第六十六条（节选）　有关主管部门、管理机构及其工作人员违反本条例规定，不履行法定职责、玩忽职守、滥用职权、徇私舞弊的，由具有行政处分权的部门责令改正；
责令事项核对
-/
def check_764f5b15458f_66 : Rule := ⟨"有关主管部门、管理机构及其工作人员违反本条例规定，不履行法定职责、玩忽职守、滥用职权、徇私舞弊的", "具有行政处分权的部门", "", .unmarked, "改正"⟩
theorem rule_764f5b15458f_66 (e : Evidence) :
    review check_764f5b15458f_66 e = .matched ↔ matched check_764f5b15458f_66 e :=
  matched_iff check_764f5b15458f_66 e
example : tests check_764f5b15458f_66 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第四十条（节选）　违反本条例规定未在采砂区域设置警示标志的，由水行政主管部门责令限期改正，
限期指令核对
-/
def check_1011717703fe_40 : Rule := ⟨"违反本条例规定未在采砂区域设置警示标志的", "水行政主管部门", "", .deadline, "改正"⟩
theorem rule_1011717703fe_40 (e : Evidence) :
    review check_1011717703fe_40 e = .matched ↔ matched check_1011717703fe_40 e :=
  matched_iff check_1011717703fe_40 e
example : tests check_1011717703fe_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
