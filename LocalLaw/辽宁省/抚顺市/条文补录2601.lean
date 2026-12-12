import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《抚顺市体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87
原文节选
第二十一条（节选）　违反本条例第八条至第十五条规定的，由体育行政部门责令限期改正。
限期指令核对
-/
def check_cb23beb2c0ac_21 : Rule := ⟨"违反本条例第八条至第十五条规定的", "体育行政部门", "", .deadline, "改正"⟩
theorem rule_cb23beb2c0ac_21 (e : Evidence) :
    review check_cb23beb2c0ac_21 e = .matched ↔ matched check_cb23beb2c0ac_21 e :=
  matched_iff check_cb23beb2c0ac_21 e
example : tests check_cb23beb2c0ac_21 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
原文节选
第二十二条（节选）　违反第二款规定，从事地方铁路建设工程勘察、设计、施工、监理、实验检测等单位，未取得相应专业资质或者超越资质等级从业的，由地方铁路管理机构责令改正；
责令事项核对
-/
def check_970e82d344b8_22 : Rule := ⟨"违反第二款规定，从事地方铁路建设工程勘察、设计、施工、监理、实验检测等单位，未取得相应专业资质或者超越资质等级从业的", "地方铁路管理机构", "", .unmarked, "改正"⟩
theorem rule_970e82d344b8_22 (e : Evidence) :
    review check_970e82d344b8_22 e = .matched ↔ matched check_970e82d344b8_22 e :=
  matched_iff check_970e82d344b8_22 e
example : tests check_970e82d344b8_22 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
原文节选
第二十四条（节选）　违反本条例第十五条规定，地方铁路运输、运营企业或者受委托维修养护单位，未依照国家、省、市制定的维修养护标准和规范，对地方铁路设施设备进行维修养护的，由地方铁路管理机构责令限期改正；
限期指令核对
-/
def check_970e82d344b8_24 : Rule := ⟨"违反本条例第十五条规定，地方铁路运输、运营企业或者受委托维修养护单位，未依照国家、省、市制定的维修养护标准和规范，对地方铁路设施设备进行维修养护的", "地方铁路管理机构", "", .deadline, "改正"⟩
theorem rule_970e82d344b8_24 (e : Evidence) :
    review check_970e82d344b8_24 e = .matched ↔ matched check_970e82d344b8_24 e :=
  matched_iff check_970e82d344b8_24 e
example : tests check_970e82d344b8_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第五十三条（节选）　违反本条例第三十四条规定，建设项目工程放线前，建设单位未在施工现场醒目位置设置建设工程规划公示牌的，由城乡规划主管部门责令限期改正。
限期指令核对
-/
def check_65f26fa73389_53 : Rule := ⟨"违反本条例第三十四条规定，建设项目工程放线前，建设单位未在施工现场醒目位置设置建设工程规划公示牌的", "城乡规划主管部门", "", .deadline, "改正"⟩
theorem rule_65f26fa73389_53 (e : Evidence) :
    review check_65f26fa73389_53 e = .matched ↔ matched check_65f26fa73389_53 e :=
  matched_iff check_65f26fa73389_53 e
example : tests check_65f26fa73389_53 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第四十五条（节选）　违反本条例第三十三条规定，擅自改变用水性质的，由市城市供水、用水行政主管部门责令限期改正，
限期指令核对
-/
def check_80292d0d0b18_45 : Rule := ⟨"违反本条例第三十三条规定，擅自改变用水性质的", "市城市供水、用水行政主管部门", "", .deadline, "改正"⟩
theorem rule_80292d0d0b18_45 (e : Evidence) :
    review check_80292d0d0b18_45 e = .matched ↔ matched check_80292d0d0b18_45 e :=
  matched_iff check_80292d0d0b18_45 e
example : tests check_80292d0d0b18_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第四十三条（节选）　违反本条例规定，擅自改装、移动、覆盖、拆除、损坏共用供热设施和供热安全警示识别标志的，由市供热行政主管部门责令限期改正；
限期指令核对
-/
def check_8169b94bbb00_43 : Rule := ⟨"违反本条例规定，擅自改装、移动、覆盖、拆除、损坏共用供热设施和供热安全警示识别标志的", "市供热行政主管部门", "", .deadline, "改正"⟩
theorem rule_8169b94bbb00_43 (e : Evidence) :
    review check_8169b94bbb00_43 e = .matched ↔ matched check_8169b94bbb00_43 e :=
  matched_iff check_8169b94bbb00_43 e
example : tests check_8169b94bbb00_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文节选
第三十三条（节选）　违反本条例第十一条规定，驾驶员未取得客运出租汽车从业资格驾驶客运出租汽车的，由道路运输管理机构责令改正，
责令事项核对
-/
def check_b84f5c8a54a7_33 : Rule := ⟨"违反本条例第十一条规定，驾驶员未取得客运出租汽车从业资格驾驶客运出租汽车的", "道路运输管理机构", "", .unmarked, "改正"⟩
theorem rule_b84f5c8a54a7_33 (e : Evidence) :
    review check_b84f5c8a54a7_33 e = .matched ↔ matched check_b84f5c8a54a7_33 e :=
  matched_iff check_b84f5c8a54a7_33 e
example : tests check_b84f5c8a54a7_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文节选
第三十四条（节选）　违反本条例第十四条规定，客运出租汽车经营者将客运出租汽车经营权租赁经营的，由道路运输管理机构责令改正，
责令事项核对
-/
def check_b84f5c8a54a7_34 : Rule := ⟨"违反本条例第十四条规定，客运出租汽车经营者将客运出租汽车经营权租赁经营的", "道路运输管理机构", "", .unmarked, "改正"⟩
theorem rule_b84f5c8a54a7_34 (e : Evidence) :
    review check_b84f5c8a54a7_34 e = .matched ↔ matched check_b84f5c8a54a7_34 e :=
  matched_iff check_b84f5c8a54a7_34 e
example : tests check_b84f5c8a54a7_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文节选
第三十六条（节选）　违反本条例第十八条规定，使用不符合国家标准和行业标准的车辆从事客运出租汽车经营的，由道路运输管理机构责令改正，
责令事项核对
-/
def check_b84f5c8a54a7_36 : Rule := ⟨"违反本条例第十八条规定，使用不符合国家标准和行业标准的车辆从事客运出租汽车经营的", "道路运输管理机构", "", .unmarked, "改正"⟩
theorem rule_b84f5c8a54a7_36 (e : Evidence) :
    review check_b84f5c8a54a7_36 e = .matched ↔ matched check_b84f5c8a54a7_36 e :=
  matched_iff check_b84f5c8a54a7_36 e
example : tests check_b84f5c8a54a7_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文节选
第三十七条（节选）　违反本条例第十九条第二款规定，非客运出租汽车安装、使用计价器和客运出租汽车顶灯的，由道路运输管理机构责令改正，
责令事项核对
-/
def check_b84f5c8a54a7_37 : Rule := ⟨"违反本条例第十九条第二款规定，非客运出租汽车安装、使用计价器和客运出租汽车顶灯的", "道路运输管理机构", "", .unmarked, "改正"⟩
theorem rule_b84f5c8a54a7_37 (e : Evidence) :
    review check_b84f5c8a54a7_37 e = .matched ↔ matched check_b84f5c8a54a7_37 e :=
  matched_iff check_b84f5c8a54a7_37 e
example : tests check_b84f5c8a54a7_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《抚顺市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
原文节选
第二十五条（节选）　违反本条例第二十条第一款规定，在二十五度以上陡坡地开垦种植农作物和建设药园（参场）、蚕场、板栗园等的，由县级以上人民政府水行政主管部门责令停止违法行为，
责令事项核对
-/
def check_6a6006ead327_25 : Rule := ⟨"违反本条例第二十条第一款规定，在二十五度以上陡坡地开垦种植农作物和建设药园（参场）、蚕场、板栗园等的", "县级以上人民政府水行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_6a6006ead327_25 (e : Evidence) :
    review check_6a6006ead327_25 e = .matched ↔ matched check_6a6006ead327_25 e :=
  matched_iff check_6a6006ead327_25 e
example : tests check_6a6006ead327_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文节选
第二十四条（节选）　违反本条例第十九条规定，未采取矿震防治措施给他人生产、生活带来危害的，由市地震行政主管部门责令限期改正；
限期指令核对
-/
def check_c77d50ab62f6_24 : Rule := ⟨"违反本条例第十九条规定，未采取矿震防治措施给他人生产、生活带来危害的", "市地震行政主管部门", "", .deadline, "改正"⟩
theorem rule_c77d50ab62f6_24 (e : Evidence) :
    review check_c77d50ab62f6_24 e = .matched ↔ matched check_c77d50ab62f6_24 e :=
  matched_iff check_c77d50ab62f6_24 e
example : tests check_c77d50ab62f6_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第三十九条（节选）　违反本条例第二十五条规定，节能监测机构的节能监测人员、重点用能单位的能源管理人员、用能单位主要耗能设备的操作人员未经节能培训和考核合格后上岗的，由节能监察机构责令限期改正。
限期指令核对
-/
def check_8cf206011961_39 : Rule := ⟨"违反本条例第二十五条规定，节能监测机构的节能监测人员、重点用能单位的能源管理人员、用能单位主要耗能设备的操作人员未经节能培训和考核合格后上岗的", "节能监察机构", "", .deadline, "改正"⟩
theorem rule_8cf206011961_39 (e : Evidence) :
    review check_8cf206011961_39 e = .matched ↔ matched check_8cf206011961_39 e :=
  matched_iff check_8cf206011961_39 e
example : tests check_8cf206011961_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
