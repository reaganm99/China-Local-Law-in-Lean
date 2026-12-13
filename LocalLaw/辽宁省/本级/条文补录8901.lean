import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第四十条（节选）　市、县人民政府或者其教育行政部门违反本条例其他规定的，由本级或者上级人民政府、上级教育行政部门责令改正，
责令改正事项核对
-/
def check_97cce4475a5f_40 : Rule :=
  ⟨"市、县人民政府或者其教育行政部门违反本条例其他规定的", "本级或者上级人民政府、上级教育行政部门", "改正", .unspecified⟩
theorem rule_97cce4475a5f_40 (e : Evidence) :
    review check_97cce4475a5f_40 e = .matched ↔ confirmed check_97cce4475a5f_40 e :=
  matched_iff check_97cce4475a5f_40 e
example : tests check_97cce4475a5f_40 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第三十九条（节选）　学校违反本条例规定的，由县级以上人民政府教育行政部门按照管理权限责令改正；
责令改正事项核对
-/
def check_8524f5f043c9_39 : Rule :=
  ⟨"学校违反本条例规定的", "县级以上人民政府教育行政部门按照管理权限", "改正", .unspecified⟩
theorem rule_8524f5f043c9_39 (e : Evidence) :
    review check_8524f5f043c9_39 e = .matched ↔ confirmed check_8524f5f043c9_39 e :=
  matched_iff check_8524f5f043c9_39 e
example : tests check_8524f5f043c9_39 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第三十八条（节选）　违反本条例规定，饲养动物不按照动物疫病强制免疫计划进行免疫接种的，由动物卫生监督机构责令改正，
责令改正事项核对
-/
def check_5f807ff1a5ba_38 : Rule :=
  ⟨"违反本条例规定，饲养动物不按照动物疫病强制免疫计划进行免疫接种的", "动物卫生监督机构", "改正", .unspecified⟩
theorem rule_5f807ff1a5ba_38 (e : Evidence) :
    review check_5f807ff1a5ba_38 e = .matched ↔ confirmed check_5f807ff1a5ba_38 e :=
  matched_iff check_5f807ff1a5ba_38 e
example : tests check_5f807ff1a5ba_38 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文节选
第四十四条（节选）　法人、其他组织或者个人未经依法登记从事司法鉴定业务的，由省司法行政部门责令停止违法活动，
责令停止事项核对
-/
def check_bd4bf52e716e_44 : Rule :=
  ⟨"法人、其他组织或者个人未经依法登记从事司法鉴定业务的", "省司法行政部门", "停止违法活动", .unspecified⟩
theorem rule_bd4bf52e716e_44 (e : Evidence) :
    review check_bd4bf52e716e_44 e = .matched ↔ confirmed check_bd4bf52e716e_44 e :=
  matched_iff check_bd4bf52e716e_44 e
example : tests check_bd4bf52e716e_44 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省基层群众性自治组织工作清单管理规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01845a220a81049e
原文节选
第十条（节选）　国家机关及其工作人员，未按照规定履行清单管理职责、开展工作，增加基层群众性自治组织负担的，由其上级机关、主管部门或者所在单位责令改正，
责令改正事项核对
-/
def check_f2ac13c1d25c_10 : Rule :=
  ⟨"国家机关及其工作人员，未按照规定履行清单管理职责、开展工作，增加基层群众性自治组织负担的", "其上级机关、主管部门或者所在单位", "改正", .unspecified⟩
theorem rule_f2ac13c1d25c_10 (e : Evidence) :
    review check_f2ac13c1d25c_10 e = .matched ↔ confirmed check_f2ac13c1d25c_10 e :=
  matched_iff check_f2ac13c1d25c_10 e
example : tests check_f2ac13c1d25c_10 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第四十四条（节选）　幼儿园违反本条例第二十五条第二款规定或者违反规定聘用人员的，由教育主管部门责令限期改正；
责令限期改正事项核对
-/
def check_c9f258317277_44 : Rule :=
  ⟨"幼儿园违反本条例第二十五条第二款规定或者违反规定聘用人员的", "教育主管部门", "改正", .deadline⟩
theorem rule_c9f258317277_44 (e : Evidence) :
    review check_c9f258317277_44 e = .matched ↔ confirmed check_c9f258317277_44 e :=
  matched_iff check_c9f258317277_44 e
example : tests check_c9f258317277_44 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第三十七条（节选）　国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行职责的，由有关部门或者所在单位责令改正；
责令改正事项核对
-/
def check_20b8f0a91543_37 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行职责的", "有关部门或者所在单位", "改正", .unspecified⟩
theorem rule_20b8f0a91543_37 (e : Evidence) :
    review check_20b8f0a91543_37 e = .matched ↔ confirmed check_20b8f0a91543_37 e :=
  matched_iff check_20b8f0a91543_37 e
example : tests check_20b8f0a91543_37 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第五十五条（节选）　职业学校、职业培训机构在职业教育活动中违反本条例其他规定的，由教育、人力资源社会保障行政部门或者其他有关部门依法责令改正；
责令改正事项核对
-/
def check_b0b24fbeb586_55 : Rule :=
  ⟨"职业学校、职业培训机构在职业教育活动中违反本条例其他规定的", "教育、人力资源社会保障行政部门或者其他有关部门依法", "改正", .unspecified⟩
theorem rule_b0b24fbeb586_55 (e : Evidence) :
    review check_b0b24fbeb586_55 e = .matched ↔ confirmed check_b0b24fbeb586_55 e :=
  matched_iff check_b0b24fbeb586_55 e
example : tests check_b0b24fbeb586_55 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第三十六条（节选）　铁路运输企业违反本条例规定，未依法履行安全管理职责和企业安全生产主体责任的，由铁路监督管理部门责令改正；
责令改正事项核对
-/
def check_6c13638bc8ac_36 : Rule :=
  ⟨"铁路运输企业违反本条例规定，未依法履行安全管理职责和企业安全生产主体责任的", "铁路监督管理部门", "改正", .unspecified⟩
theorem rule_6c13638bc8ac_36 (e : Evidence) :
    review check_6c13638bc8ac_36 e = .matched ↔ confirmed check_6c13638bc8ac_36 e :=
  matched_iff check_6c13638bc8ac_36 e
example : tests check_6c13638bc8ac_36 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
