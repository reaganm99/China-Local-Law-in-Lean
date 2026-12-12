import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第四十条（节选）　用户对室内温度检测结果有异议的，可以委托双方认可的法定检测机构进行检测。
条件许可行为
-/
def check_4e48627bf47d_40 : Rule := ⟨.may, some "用户对室内温度检测结果有异议的", none, "委托双方认可的法定检测机构进行检测"⟩
theorem rule_4e48627bf47d_40 (x : Request) :
    basis check_4e48627bf47d_40 x = .allowed ↔ established check_4e48627bf47d_40 x :=
  basis_iff check_4e48627bf47d_40 x
example : tests check_4e48627bf47d_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第六十条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作机构可以组织对地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_8cc1596624e5_60 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会法制工作机构", "组织对地方性法规中有关规定进行立法后评估"⟩
theorem rule_8cc1596624e5_60 (x : Request) :
    basis check_8cc1596624e5_60 x = .allowed ↔ established check_8cc1596624e5_60 x :=
  basis_iff check_8cc1596624e5_60 x
example : tests check_8cc1596624e5_60 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第六十三条（节选）　有关的专门委员会和常务委员会工作机构可以对报送备案的规章进行主动审查。
主体许可行为
-/
def check_8cc1596624e5_63 : Rule := ⟨.may, none, some "有关的专门委员会和常务委员会工作机构", "对报送备案的规章进行主动审查"⟩
theorem rule_8cc1596624e5_63 (x : Request) :
    basis check_8cc1596624e5_63 x = .allowed ↔ established check_8cc1596624e5_63 x :=
  basis_iff check_8cc1596624e5_63 x
example : tests check_8cc1596624e5_63 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《聊城市危险废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0242f69cb7fca
原文节选
第六条（节选）　任何单位和个人发现负有危险废物污染防治监督管理职责的部门不依法履行职责的，有权向其上级机关或者监察机关举报。
条件权利行使
-/
def check_3bbf19720111_6 : Rule := ⟨.right, some "任何单位和个人发现负有危险废物污染防治监督管理职责的部门不依法履行职责的", none, "向其上级机关或者监察机关举报"⟩
theorem rule_3bbf19720111_6 (x : Request) :
    basis check_3bbf19720111_6 x = .entitled ↔ established check_3bbf19720111_6 x :=
  basis_iff check_3bbf19720111_6 x
example : tests check_3bbf19720111_6 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第十条（节选）　任何单位和个人有权对破坏历史文化名城、名镇、名村等保护对象的行为进行劝阻、举报和投诉。
主体权利行使
-/
def check_3fcc33cad437_10 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏历史文化名城、名镇、名村等保护对象的行为进行劝阻、举报和投诉"⟩
theorem rule_3fcc33cad437_10 (x : Request) :
    basis check_3fcc33cad437_10 x = .entitled ↔ established check_3fcc33cad437_10 x :=
  basis_iff check_3fcc33cad437_10 x
example : tests check_3fcc33cad437_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第五十条（节选）　县（市、区）人民政府可以从保护资金中对历史建筑、传统风貌建筑的维护和修缮给予补助。
主体许可行为
-/
def check_3fcc33cad437_50 : Rule := ⟨.may, none, some "县（市、区）人民政府", "从保护资金中对历史建筑、传统风貌建筑的维护和修缮给予补助"⟩
theorem rule_3fcc33cad437_50 (x : Request) :
    basis check_3fcc33cad437_50 x = .allowed ↔ established check_3fcc33cad437_50 x :=
  basis_iff check_3fcc33cad437_50 x
example : tests check_3fcc33cad437_50 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
原文节选
第九条（节选）　经济困难的失能老年人家庭对居所进行适老化改造、装配康复辅助器具、安装智慧照护设施的，市、县（市、区）人民政府可以给予资金补助。
条件许可行为
-/
def check_ce119d5a9910_9 : Rule := ⟨.may, some "经济困难的失能老年人家庭对居所进行适老化改造、装配康复辅助器具、安装智慧照护设施的", some "市、县（市、区）人民政府", "给予资金补助"⟩
theorem rule_ce119d5a9910_9 (x : Request) :
    basis check_ce119d5a9910_9 x = .allowed ↔ established check_ce119d5a9910_9 x :=
  basis_iff check_ce119d5a9910_9 x
example : tests check_ce119d5a9910_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第三十九条（节选）　公民有权劝阻、制止、举报不文明行为。
主体权利行使
-/
def check_fe26c23acc48_39 : Rule := ⟨.right, none, some "公民", "劝阻、制止、举报不文明行为"⟩
theorem rule_fe26c23acc48_39 (x : Request) :
    basis check_fe26c23acc48_39 x = .entitled ↔ established check_fe26c23acc48_39 x :=
  basis_iff check_fe26c23acc48_39 x
example : tests check_fe26c23acc48_39 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第四十一条（节选）　任何单位和个人有权对相关部门及其工作人员不履行或者不正确履行文明行为促进法定职责的行为进行检举和控告。
主体权利行使
-/
def check_fe26c23acc48_41 : Rule := ⟨.right, none, some "任何单位和个人", "对相关部门及其工作人员不履行或者不正确履行文明行为促进法定职责的行为进行检举和控告"⟩
theorem rule_fe26c23acc48_41 (x : Request) :
    basis check_fe26c23acc48_41 x = .entitled ↔ established check_fe26c23acc48_41 x :=
  basis_iff check_fe26c23acc48_41 x
example : tests check_fe26c23acc48_41 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第九条（节选）　主要配套设施设备和相关场地能够分割并独立使用的，可以划分为不同的物业服务区域。
条件许可行为
-/
def check_1d5ed61d42c6_9 : Rule := ⟨.may, some "主要配套设施设备和相关场地能够分割并独立使用的", none, "划分为不同的物业服务区域"⟩
theorem rule_1d5ed61d42c6_9 (x : Request) :
    basis check_1d5ed61d42c6_9 x = .allowed ↔ established check_1d5ed61d42c6_9 x :=
  basis_iff check_1d5ed61d42c6_9 x
example : tests check_1d5ed61d42c6_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第二十一条（节选）　业主为法人或者其他组织的，可以推荐本组织人员参选业主委员会委员、候补委员。
条件许可行为
-/
def check_1d5ed61d42c6_21 : Rule := ⟨.may, some "业主为法人或者其他组织的", none, "推荐本组织人员参选业主委员会委员、候补委员"⟩
theorem rule_1d5ed61d42c6_21 (x : Request) :
    basis check_1d5ed61d42c6_21 x = .allowed ↔ established check_1d5ed61d42c6_21 x :=
  basis_iff check_1d5ed61d42c6_21 x
example : tests check_1d5ed61d42c6_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第四十条（节选）　业主违反约定逾期不支付物业服务费的，业主委员会、物业服务人有权催告其在合理期限内支付；
条件权利行使
-/
def check_1d5ed61d42c6_40 : Rule := ⟨.right, some "业主违反约定逾期不支付物业服务费的", some "业主委员会、物业服务人", "催告其在合理期限内支付"⟩
theorem rule_1d5ed61d42c6_40 (x : Request) :
    basis check_1d5ed61d42c6_40 x = .entitled ↔ established check_1d5ed61d42c6_40 x :=
  basis_iff check_1d5ed61d42c6_40 x
example : tests check_1d5ed61d42c6_40 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第四十九条（节选）　逾期仍未进行维修、更新和改造的，县（市、区）人民政府住房城乡建设主管部门可以组织维修、更新和改造。
条件许可行为
-/
def check_1d5ed61d42c6_49 : Rule := ⟨.may, some "逾期仍未进行维修、更新和改造的", some "县（市、区）人民政府住房城乡建设主管部门", "组织维修、更新和改造"⟩
theorem rule_1d5ed61d42c6_49 (x : Request) :
    basis check_1d5ed61d42c6_49 x = .allowed ↔ established check_1d5ed61d42c6_49 x :=
  basis_iff check_1d5ed61d42c6_49 x
example : tests check_1d5ed61d42c6_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《聊城市献血办法》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c44b09fb137f
原文节选
第七条（节选）　献血者累计献血一千毫升以上的，可以终身享受无限量免费用血。
条件许可行为
-/
def check_420836ea8bfc_7 : Rule := ⟨.may, some "献血者累计献血一千毫升以上的", none, "终身享受无限量免费用血"⟩
theorem rule_420836ea8bfc_7 (x : Request) :
    basis check_420836ea8bfc_7 x = .allowed ↔ established check_420836ea8bfc_7 x :=
  basis_iff check_420836ea8bfc_7 x
example : tests check_420836ea8bfc_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第四十条（节选）　遇到转弯或者遇有障碍时，可以临时借用其他车道。
条件许可行为
-/
def check_c558358b5288_40 : Rule := ⟨.may, some "遇到转弯或者遇有障碍时", none, "临时借用其他车道"⟩
theorem rule_c558358b5288_40 (x : Request) :
    basis check_c558358b5288_40 x = .allowed ↔ established check_c558358b5288_40 x :=
  basis_iff check_c558358b5288_40 x
example : tests check_c558358b5288_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第五十六条（节选）　县（市、区）人民政府可以对三轮车、四轮车、摩托车、互联网租赁自行车等车辆统计备案、规范管理。
主体许可行为
-/
def check_c558358b5288_56 : Rule := ⟨.may, none, some "县（市、区）人民政府", "对三轮车、四轮车、摩托车、互联网租赁自行车等车辆统计备案、规范管理"⟩
theorem rule_c558358b5288_56 (x : Request) :
    basis check_c558358b5288_56 x = .allowed ↔ established check_c558358b5288_56 x :=
  basis_iff check_c558358b5288_56 x
example : tests check_c558358b5288_56 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
