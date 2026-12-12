import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第十四条（节选）　对泉州世界遗产保护区划内可能影响遗产突出普遍价值及其真实性、完整性的建设工程，市人民政府应当组织有关主管部门，
同一记录办理事项核对
-/
def check_706626cb4662_14 : Rule :=
  ⟨"对泉州世界遗产保护区划内可能影响遗产突出普遍价值及其真实性、完整性的建设工程，市人民政府应当", false, .actOrganize, "有关主管部门"⟩
theorem rule_706626cb4662_14 (e : Evidence) :
    review check_706626cb4662_14 e = .matched ↔ backed check_706626cb4662_14 e :=
  matched_iff check_706626cb4662_14 e
example : tests check_706626cb4662_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当制定政策，
同一记录办理事项核对
-/
def check_706626cb4662_24 : Rule :=
  ⟨"市、县（市、区）人民政府应当", false, .actMake, "政策"⟩
theorem rule_706626cb4662_24 (e : Evidence) :
    review check_706626cb4662_24 e = .matched ↔ backed check_706626cb4662_24 e :=
  matched_iff check_706626cb4662_24 e
example : tests check_706626cb4662_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第十七条（节选）　市、县（市、区）教育部门应当健全孤独症儿童教育科学评估机制，
同一记录办理事项核对
-/
def check_1cb202aeb7f6_17 : Rule :=
  ⟨"市、县（市、区）教育部门应当", false, .actStrengthen, "孤独症儿童教育科学评估机制"⟩
theorem rule_1cb202aeb7f6_17 (e : Evidence) :
    review check_1cb202aeb7f6_17 e = .matched ↔ backed check_1cb202aeb7f6_17 e :=
  matched_iff check_1cb202aeb7f6_17 e
example : tests check_1cb202aeb7f6_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第十五条（节选）　临街建筑工地、待建用地、闲置用地或者店面装修应当设置符合安全要求的围墙、围挡。
同一记录办理事项核对
-/
def check_b6387b71898a_15 : Rule :=
  ⟨"临街建筑工地、待建用地、闲置用地或者店面装修应当", false, .actSetUp, "符合安全要求的围墙、围挡"⟩
theorem rule_b6387b71898a_15 (e : Evidence) :
    review check_b6387b71898a_15 e = .matched ↔ backed check_b6387b71898a_15 e :=
  matched_iff check_b6387b71898a_15 e
example : tests check_b6387b71898a_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文节选
第十二条（节选）　海丝史迹所在地的文物行政主管部门应当设置保护标志。
同一记录办理事项核对
-/
def check_65606d3832da_12 : Rule :=
  ⟨"海丝史迹所在地的文物行政主管部门应当", false, .actSetUp, "保护标志"⟩
theorem rule_65606d3832da_12 (e : Evidence) :
    review check_65606d3832da_12 e = .matched ↔ backed check_65606d3832da_12 e :=
  matched_iff check_65606d3832da_12 e
example : tests check_65606d3832da_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第四十二条（节选）　社会信用服务机构应当制定机构及其从业人员的基本行为准则和业务规范，
同一记录办理事项核对
-/
def check_c3f7e276aea0_42 : Rule :=
  ⟨"社会信用服务机构应当", false, .actMake, "机构及其从业人员的基本行为准则和业务规范"⟩
theorem rule_c3f7e276aea0_42 (e : Evidence) :
    review check_c3f7e276aea0_42 e = .matched ↔ backed check_c3f7e276aea0_42 e :=
  matched_iff check_c3f7e276aea0_42 e
example : tests check_c3f7e276aea0_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
