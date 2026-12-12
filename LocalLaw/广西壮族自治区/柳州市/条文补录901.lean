import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第十条（节选）　任何组织和个人有权对破坏传统村落的行为进行劝阻、投诉和举报。
主体权利行使
-/
def check_26db3c0682d0_10 : Rule := ⟨.right, none, some "任何组织和个人", "对破坏传统村落的行为进行劝阻、投诉和举报"⟩
theorem rule_26db3c0682d0_10 (x : Request) :
    basis check_26db3c0682d0_10 x = .entitled ↔ established check_26db3c0682d0_10 x :=
  basis_iff check_26db3c0682d0_10 x
example : tests check_26db3c0682d0_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第三十二条（节选）　县（区）人民政府可以对重点保护传统建筑的维护修缮给予补助；
主体许可行为
-/
def check_26db3c0682d0_32 : Rule := ⟨.may, none, some "县（区）人民政府", "对重点保护传统建筑的维护修缮给予补助"⟩
theorem rule_26db3c0682d0_32 (x : Request) :
    basis check_26db3c0682d0_32 x = .allowed ↔ established check_26db3c0682d0_32 x :=
  basis_iff check_26db3c0682d0_32 x
example : tests check_26db3c0682d0_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第三十九条（节选）　村（居）民委员会可以设立集体经济实体对传统村落进行合理开发。
主体许可行为
-/
def check_26db3c0682d0_39 : Rule := ⟨.may, none, some "村（居）民委员会", "设立集体经济实体对传统村落进行合理开发"⟩
theorem rule_26db3c0682d0_39 (x : Request) :
    basis check_26db3c0682d0_39 x = .allowed ↔ established check_26db3c0682d0_39 x :=
  basis_iff check_26db3c0682d0_39 x
example : tests check_26db3c0682d0_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文节选
第九条（节选）　任何单位和个人有权对违法停车、改变停车场使用性质、违法从事停车经营、擅自设置停车障碍物、擅自划设道路临时停车泊位等进行劝阻、举报。
主体权利行使
-/
def check_892e1d1ea7c3_9 : Rule := ⟨.right, none, some "任何单位和个人", "对违法停车、改变停车场使用性质、违法从事停车经营、擅自设置停车障碍物、擅自划设道路临时停车泊位等进行劝阻、举报"⟩
theorem rule_892e1d1ea7c3_9 (x : Request) :
    basis check_892e1d1ea7c3_9 x = .entitled ↔ established check_892e1d1ea7c3_9 x :=
  basis_iff check_892e1d1ea7c3_9 x
example : tests check_892e1d1ea7c3_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文节选
第二十二条（节选）　劝阻、制止无效的，可以报告有关部门到场依法处置。
条件许可行为
-/
def check_892e1d1ea7c3_22 : Rule := ⟨.may, some "劝阻、制止无效的", none, "报告有关部门到场依法处置"⟩
theorem rule_892e1d1ea7c3_22 (x : Request) :
    basis check_892e1d1ea7c3_22 x = .allowed ↔ established check_892e1d1ea7c3_22 x :=
  basis_iff check_892e1d1ea7c3_22 x
example : tests check_892e1d1ea7c3_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第十二条（节选）　任何单位和个人有权投诉和举报损害柳州螺蛳粉产业发展的违法行为。
主体权利行使
-/
def check_5515cb2c5de3_12 : Rule := ⟨.right, none, some "任何单位和个人", "投诉和举报损害柳州螺蛳粉产业发展的违法行为"⟩
theorem rule_5515cb2c5de3_12 (x : Request) :
    basis check_5515cb2c5de3_12 x = .entitled ↔ established check_5515cb2c5de3_12 x :=
  basis_iff check_5515cb2c5de3_12 x
example : tests check_5515cb2c5de3_12 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第九条（节选）　任何单位和个人有权举报和投诉污染、破坏柳江流域生态环境的行为。
主体权利行使
-/
def check_ced97e37df00_9 : Rule := ⟨.right, none, some "任何单位和个人", "举报和投诉污染、破坏柳江流域生态环境的行为"⟩
theorem rule_ced97e37df00_9 (x : Request) :
    basis check_ced97e37df00_9 x = .entitled ↔ established check_ced97e37df00_9 x :=
  basis_iff check_ced97e37df00_9 x
example : tests check_ced97e37df00_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第五十六条（节选）　市人民政府及其指定的部门因与造成生态环境损害的单位或者个人经磋商未达成一致或者无法进行磋商的，可以依法提起生态环境损害赔偿诉讼。
条件许可行为
-/
def check_ced97e37df00_56 : Rule := ⟨.may, some "市人民政府及其指定的部门因与造成生态环境损害的单位或者个人经磋商未达成一致或者无法进行磋商的", none, "依法提起生态环境损害赔偿诉讼"⟩
theorem rule_ced97e37df00_56 (x : Request) :
    basis check_ced97e37df00_56 x = .allowed ↔ established check_ced97e37df00_56 x :=
  basis_iff check_ced97e37df00_56 x
example : tests check_ced97e37df00_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第十条（节选）　国家机关、社会团体、企业事业组织以及公民可以向常务委员会提出立法建议项目。
主体许可行为
-/
def check_625dff11d637_10 : Rule := ⟨.may, none, some "国家机关、社会团体、企业事业组织以及公民", "向常务委员会提出立法建议项目"⟩
theorem rule_625dff11d637_10 (x : Request) :
    basis check_625dff11d637_10 x = .allowed ↔ established check_625dff11d637_10 x :=
  basis_iff check_625dff11d637_10 x
example : tests check_625dff11d637_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第五十六条（节选）　有关的专门委员会、常务委员会法制工作机构在审查中认为市人民政府规章同上位法相抵触的，可以向市人民政府提出书面审查意见；
条件许可行为
-/
def check_625dff11d637_56 : Rule := ⟨.may, some "有关的专门委员会、常务委员会法制工作机构在审查中认为市人民政府规章同上位法相抵触的", none, "向市人民政府提出书面审查意见"⟩
theorem rule_625dff11d637_56 (x : Request) :
    basis check_625dff11d637_56 x = .allowed ↔ established check_625dff11d637_56 x :=
  basis_iff check_625dff11d637_56 x
example : tests check_625dff11d637_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第六十八条（节选）　地方性法规实施后，有关的专门委员会、常务委员会法制工作机构可以组织对该地方性法规或者地方性法规中有关规定进行评估。
条件许可行为
-/
def check_625dff11d637_68 : Rule := ⟨.may, some "地方性法规实施后", some "有关的专门委员会、常务委员会法制工作机构", "组织对该地方性法规或者地方性法规中有关规定进行评估"⟩
theorem rule_625dff11d637_68 (x : Request) :
    basis check_625dff11d637_68 x = .allowed ↔ established check_625dff11d637_68 x :=
  basis_iff check_625dff11d637_68 x
example : tests check_625dff11d637_68 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文节选
第七条（节选）　任何单位和个人有权举报、投诉破坏莲花山生态环境和公共设施的行为。
主体权利行使
-/
def check_eea38aadb2d2_7 : Rule := ⟨.right, none, some "任何单位和个人", "举报、投诉破坏莲花山生态环境和公共设施的行为"⟩
theorem rule_eea38aadb2d2_7 (x : Request) :
    basis check_eea38aadb2d2_7 x = .entitled ↔ established check_eea38aadb2d2_7 x :=
  basis_iff check_eea38aadb2d2_7 x
example : tests check_eea38aadb2d2_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
