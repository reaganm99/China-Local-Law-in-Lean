import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文节选
第七条（节选）　村民委员会、居民委员会可以组织就本区域内养犬有关事项依法纳入村规民约、居民公约。
主体许可行为
-/
def check_87a1d7fc743c_7 : Rule := ⟨.may, none, some "村民委员会、居民委员会", "组织就本区域内养犬有关事项依法纳入村规民约、居民公约"⟩
theorem rule_87a1d7fc743c_7 (x : Request) :
    basis check_87a1d7fc743c_7 x = .allowed ↔ established check_87a1d7fc743c_7 x :=
  basis_iff check_87a1d7fc743c_7 x
example : tests check_87a1d7fc743c_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文节选
第八条（节选）　合浦汉墓群管理机构可以通过与村（居）民委员会签订保护协议等形式明确村（居）民委员会文物保护的范围、责任和报酬。
主体许可行为
-/
def check_8db319d20e08_8 : Rule := ⟨.may, none, some "合浦汉墓群管理机构", "通过与村（居）民委员会签订保护协议等形式明确村（居）民委员会文物保护的范围、责任和报酬"⟩
theorem rule_8db319d20e08_8 (x : Request) :
    basis check_8db319d20e08_8 x = .allowed ↔ established check_8db319d20e08_8 x :=
  basis_iff check_8db319d20e08_8 x
example : tests check_8db319d20e08_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文节选
第十二条（节选）　市城市绿化行政主管部门可以组织专家对设计方案进行论证。
主体许可行为
-/
def check_5beb8b9688e2_12 : Rule := ⟨.may, none, some "市城市绿化行政主管部门", "组织专家对设计方案进行论证"⟩
theorem rule_5beb8b9688e2_12 (x : Request) :
    basis check_5beb8b9688e2_12 x = .allowed ↔ established check_5beb8b9688e2_12 x :=
  basis_iff check_5beb8b9688e2_12 x
example : tests check_5beb8b9688e2_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
原文节选
第二十三条（节选）　市、县（区）人民政府相关部门可以依法将符合条件的民宿确定为政府采购的入围供应商。
主体许可行为
-/
def check_81b656b923e3_23 : Rule := ⟨.may, none, some "市、县（区）人民政府相关部门", "依法将符合条件的民宿确定为政府采购的入围供应商"⟩
theorem rule_81b656b923e3_23 (x : Request) :
    basis check_81b656b923e3_23 x = .allowed ↔ established check_81b656b923e3_23 x :=
  basis_iff check_81b656b923e3_23 x
example : tests check_81b656b923e3_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第五条（节选）　在开展涠洲岛生态环境保护工作中，可以依据法律、法规相对集中实施行政许可、行政处罚以及与行政处罚权有关的行政强制措施。
条件许可行为
-/
def check_f3bf2095b7ad_5 : Rule := ⟨.may, some "在开展涠洲岛生态环境保护工作中", none, "依据法律、法规相对集中实施行政许可、行政处罚以及与行政处罚权有关的行政强制措施"⟩
theorem rule_f3bf2095b7ad_5 (x : Request) :
    basis check_f3bf2095b7ad_5 x = .allowed ↔ established check_f3bf2095b7ad_5 x :=
  basis_iff check_f3bf2095b7ad_5 x
example : tests check_f3bf2095b7ad_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第十条（节选）　国家机关、社会团体、企业事业组织和公民可以向常务委员会提出立法建议项目。
主体许可行为
-/
def check_321b9ca12ad7_10 : Rule := ⟨.may, none, some "国家机关、社会团体、企业事业组织和公民", "向常务委员会提出立法建议项目"⟩
theorem rule_321b9ca12ad7_10 (x : Request) :
    basis check_321b9ca12ad7_10 x = .allowed ↔ established check_321b9ca12ad7_10 x :=
  basis_iff check_321b9ca12ad7_10 x
example : tests check_321b9ca12ad7_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第六十四条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作机构在审查中认为市人民政府规章同上位法相抵触的，可以与制定机关沟通或者向制定机关提出书面审查意见；
条件许可行为
-/
def check_321b9ca12ad7_64 : Rule := ⟨.may, some "市人民代表大会有关的专门委员会、常务委员会法制工作机构在审查中认为市人民政府规章同上位法相抵触的", none, "与制定机关沟通或者向制定机关提出书面审查意见"⟩
theorem rule_321b9ca12ad7_64 (x : Request) :
    basis check_321b9ca12ad7_64 x = .allowed ↔ established check_321b9ca12ad7_64 x :=
  basis_iff check_321b9ca12ad7_64 x
example : tests check_321b9ca12ad7_64 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第十七条（节选）　市、县（区）人民政府可以从保护资金中对历史建筑和传统风貌建筑的维护和修缮给予补助。
主体许可行为
-/
def check_8ac48433caf4_17 : Rule := ⟨.may, none, some "市、县（区）人民政府", "从保护资金中对历史建筑和传统风貌建筑的维护和修缮给予补助"⟩
theorem rule_8ac48433caf4_17 (x : Request) :
    basis check_8ac48433caf4_17 x = .allowed ↔ established check_8ac48433caf4_17 x :=
  basis_iff check_8ac48433caf4_17 x
example : tests check_8ac48433caf4_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
