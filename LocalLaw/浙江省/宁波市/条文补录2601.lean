import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第九十五条（节选）　业主委员会及其成员违反本条例规定，不履行相关职责或者实施相关禁止性行为的，由镇（乡）人民政府、街道办事处、区（县、市）物业主管部门责令改正；
责令事项核对
-/
def check_b4d71d310d83_95 : Rule := ⟨"业主委员会及其成员违反本条例规定，不履行相关职责或者实施相关禁止性行为的", "镇（乡）人民政府、街道办事处、区（县、市）物业主管部门", "", .unmarked, "改正"⟩
theorem rule_b4d71d310d83_95 (e : Evidence) :
    review check_b4d71d310d83_95 e = .matched ↔ matched check_b4d71d310d83_95 e :=
  matched_iff check_b4d71d310d83_95 e
example : tests check_b4d71d310d83_95 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第三十八条（节选）　违反本条例第六条第三款、第七条第一款规定的，由信息化行政部门责令改正，
责令事项核对
-/
def check_ee8ab006d478_38 : Rule := ⟨"违反本条例第六条第三款、第七条第一款规定的", "信息化行政部门", "", .unmarked, "改正"⟩
theorem rule_ee8ab006d478_38 (e : Evidence) :
    review check_ee8ab006d478_38 e = .matched ↔ matched check_ee8ab006d478_38 e :=
  matched_iff check_ee8ab006d478_38 e
example : tests check_ee8ab006d478_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第三十九条（节选）　违反本条例第十四条第一款规定的，由信息化行政部门责令改正，
责令事项核对
-/
def check_ee8ab006d478_39 : Rule := ⟨"违反本条例第十四条第一款规定的", "信息化行政部门", "", .unmarked, "改正"⟩
theorem rule_ee8ab006d478_39 (e : Evidence) :
    review check_ee8ab006d478_39 e = .matched ↔ matched check_ee8ab006d478_39 e :=
  matched_iff check_ee8ab006d478_39 e
example : tests check_ee8ab006d478_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第四十条（节选）　违反本条例第二十二条规定，擅自改变停车场使用性质、缩小使用范围或者变公共停车位为专用停车位的，由城乡规划主管部门责令限期改正，
限期指令核对
-/
def check_26dac7a75827_40 : Rule := ⟨"违反本条例第二十二条规定，擅自改变停车场使用性质、缩小使用范围或者变公共停车位为专用停车位的", "城乡规划主管部门", "", .deadline, "改正"⟩
theorem rule_26dac7a75827_40 (e : Evidence) :
    review check_26dac7a75827_40 e = .matched ↔ matched check_26dac7a75827_40 e :=
  matched_iff check_26dac7a75827_40 e
example : tests check_26dac7a75827_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第四十一条（节选）　违反本条例第二十三条规定，公共停车场经营未按照规定报城市管理部门备案的，由城市管理部门责令限期改正，
限期指令核对
-/
def check_26dac7a75827_41 : Rule := ⟨"违反本条例第二十三条规定，公共停车场经营未按照规定报城市管理部门备案的", "城市管理部门", "", .deadline, "改正"⟩
theorem rule_26dac7a75827_41 (e : Evidence) :
    review check_26dac7a75827_41 e = .matched ↔ matched check_26dac7a75827_41 e :=
  matched_iff check_26dac7a75827_41 e
example : tests check_26dac7a75827_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第四十一条（节选）　违反本条例第二十二条第一款规定，建设单位未按照经批准的城市绿地建设工程设计方案组织施工，造成绿地面积减损的，由城市绿化行政主管部门责令停止施工，
责令事项核对
-/
def check_ff74d3ef57ae_41 : Rule := ⟨"违反本条例第二十二条第一款规定，建设单位未按照经批准的城市绿地建设工程设计方案组织施工，造成绿地面积减损的", "城市绿化行政主管部门", "", .unmarked, "停止施工"⟩
theorem rule_ff74d3ef57ae_41 (e : Evidence) :
    review check_ff74d3ef57ae_41 e = .matched ↔ matched check_ff74d3ef57ae_41 e :=
  matched_iff check_ff74d3ef57ae_41 e
example : tests check_ff74d3ef57ae_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第四十四条（节选）　违反本条例第三十一条规定，擅自占用、拆除按照规定抵扣绿地规划指标的屋顶绿化、垂直绿化等立体绿化及设施，或者拆除后未及时恢复立体绿化的，由城市绿化行政主管部门责令停止违法行为，
责令事项核对
-/
def check_ff74d3ef57ae_44 : Rule := ⟨"违反本条例第三十一条规定，擅自占用、拆除按照规定抵扣绿地规划指标的屋顶绿化、垂直绿化等立体绿化及设施，或者拆除后未及时恢复立体绿化的", "城市绿化行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_ff74d3ef57ae_44 (e : Evidence) :
    review check_ff74d3ef57ae_44 e = .matched ↔ matched check_ff74d3ef57ae_44 e :=
  matched_iff check_ff74d3ef57ae_44 e
example : tests check_ff74d3ef57ae_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文节选
第四十六条（节选）　未经批准擅自举办学前教育机构的，由所在地教育行政部门责令限期改正；
限期指令核对
-/
def check_7fec29b3729d_46 : Rule := ⟨"未经批准擅自举办学前教育机构的", "所在地教育行政部门", "", .deadline, "改正"⟩
theorem rule_7fec29b3729d_46 (e : Evidence) :
    review check_7fec29b3729d_46 e = .matched ↔ matched check_7fec29b3729d_46 e :=
  matched_iff check_7fec29b3729d_46 e
example : tests check_7fec29b3729d_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
原文节选
第二十六条（节选）　宗教活动场所违反本办法第十条规定，未建立有关管理制度或者管理制度不符合要求的，由宗教事务部门责令改正；
责令事项核对
-/
def check_674c77bc9eb8_26 : Rule := ⟨"宗教活动场所违反本办法第十条规定，未建立有关管理制度或者管理制度不符合要求的", "宗教事务部门", "", .unmarked, "改正"⟩
theorem rule_674c77bc9eb8_26 (e : Evidence) :
    review check_674c77bc9eb8_26 e = .matched ↔ matched check_674c77bc9eb8_26 e :=
  matched_iff check_674c77bc9eb8_26 e
example : tests check_674c77bc9eb8_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文节选
第五十一条（节选）　违反本条例第二十四条第一款规定，个人或者未取得核准文件的单位违法从事建筑垃圾道路运输的，由市容环境卫生主管部门责令改正，
责令事项核对
-/
def check_4308aac2db1e_51 : Rule := ⟨"违反本条例第二十四条第一款规定，个人或者未取得核准文件的单位违法从事建筑垃圾道路运输的", "市容环境卫生主管部门", "", .unmarked, "改正"⟩
theorem rule_4308aac2db1e_51 (e : Evidence) :
    review check_4308aac2db1e_51 e = .matched ↔ matched check_4308aac2db1e_51 e :=
  matched_iff check_4308aac2db1e_51 e
example : tests check_4308aac2db1e_51 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第三十五条（节选）　慈善组织违反本条例第十一条第二款规定，对外发布的慈善项目名称、内容、执行周期等信息与备案信息不一致的，由民政部门责令限期改正，
限期指令核对
-/
def check_f432637d663b_35 : Rule := ⟨"慈善组织违反本条例第十一条第二款规定，对外发布的慈善项目名称、内容、执行周期等信息与备案信息不一致的", "民政部门", "", .deadline, "改正"⟩
theorem rule_f432637d663b_35 (e : Evidence) :
    review check_f432637d663b_35 e = .matched ↔ matched check_f432637d663b_35 e :=
  matched_iff check_f432637d663b_35 e
example : tests check_f432637d663b_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第三十八条（节选）　社会组织和个人擅自举办民办学校的，由有关行政管理部门责令限期改正，
限期指令核对
-/
def check_3ee3c60b51c1_38 : Rule := ⟨"社会组织和个人擅自举办民办学校的", "有关行政管理部门", "", .deadline, "改正"⟩
theorem rule_3ee3c60b51c1_38 (e : Evidence) :
    review check_3ee3c60b51c1_38 e = .matched ↔ matched check_3ee3c60b51c1_38 e :=
  matched_iff check_3ee3c60b51c1_38 e
example : tests check_3ee3c60b51c1_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文节选
第二十九条（节选）　违反本规定第十七条第二款规定，建设项目投入生产运营后，生产经营项目发生变更，建设单位未采取符合环境污染防治要求的环境保护措施的，由环境保护主管部门责令改正，
责令事项核对
-/
def check_2acdb610d04e_29 : Rule := ⟨"违反本规定第十七条第二款规定，建设项目投入生产运营后，生产经营项目发生变更，建设单位未采取符合环境污染防治要求的环境保护措施的", "环境保护主管部门", "", .unmarked, "改正"⟩
theorem rule_2acdb610d04e_29 (e : Evidence) :
    review check_2acdb610d04e_29 e = .matched ↔ matched check_2acdb610d04e_29 e :=
  matched_iff check_2acdb610d04e_29 e
example : tests check_2acdb610d04e_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第四十六条（节选）　违反本条例第三十一条第二款规定，公共建筑室内空调温度设置不符合规定的，由节能行政主管部门责令改正。
责令事项核对
-/
def check_1787aa1f89ec_46 : Rule := ⟨"违反本条例第三十一条第二款规定，公共建筑室内空调温度设置不符合规定的", "节能行政主管部门", "", .unmarked, "改正"⟩
theorem rule_1787aa1f89ec_46 (e : Evidence) :
    review check_1787aa1f89ec_46 e = .matched ↔ matched check_1787aa1f89ec_46 e :=
  matched_iff check_1787aa1f89ec_46 e
example : tests check_1787aa1f89ec_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《宁波市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804ae93097625b
原文节选
第二十四条（节选）　违反本条例规定，公民、法人或者其他组织在申报项目保护单位或者代表性传承人过程中弄虚作假的，由文化主管部门责令改正，
责令事项核对
-/
def check_518174251823_24 : Rule := ⟨"违反本条例规定，公民、法人或者其他组织在申报项目保护单位或者代表性传承人过程中弄虚作假的", "文化主管部门", "", .unmarked, "改正"⟩
theorem rule_518174251823_24 (e : Evidence) :
    review check_518174251823_24 e = .matched ↔ matched check_518174251823_24 e :=
  matched_iff check_518174251823_24 e
example : tests check_518174251823_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
