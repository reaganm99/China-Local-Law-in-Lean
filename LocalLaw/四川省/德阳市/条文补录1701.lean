import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第五条（节选）　市和区（市、县）人民政府应当加强本辖区优化营商环境工作的组织领导，
加强工作
-/
def check_493a3e7989c6_5 : Rule := ⟨"市和区（市、县）人民政府", .strengthen, "本辖区优化营商环境工作的组织领导"⟩
theorem rule_493a3e7989c6_5 (e : Evidence) :
    review check_493a3e7989c6_5 e = .missing ↔ gap check_493a3e7989c6_5 e :=
  gap_iff check_493a3e7989c6_5 e
example : tests check_493a3e7989c6_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第二十九条（节选）　市和区（市、县）人民政府及其有关部门应当加强跨域通办线上专区和线下专窗建设，
加强工作
-/
def check_493a3e7989c6_29 : Rule := ⟨"市和区（市、县）人民政府及其有关部门", .strengthen, "跨域通办线上专区和线下专窗建设"⟩
theorem rule_493a3e7989c6_29 (e : Evidence) :
    review check_493a3e7989c6_29 e = .missing ↔ gap check_493a3e7989c6_29 e :=
  gap_iff check_493a3e7989c6_29 e
example : tests check_493a3e7989c6_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德阳市华强沟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0424d77620cac
原文节选
第四条（节选）　旌阳区、罗江区、什邡市、绵竹市人民政府应当加强本行政区域内华强沟水库饮用水水源保护区、准保护区及人民渠沿线污染综合治理，
加强工作
-/
def check_423f8109b586_4 : Rule := ⟨"旌阳区、罗江区、什邡市、绵竹市人民政府", .strengthen, "本行政区域内华强沟水库饮用水水源保护区、准保护区及人民渠沿线污染综合治理"⟩
theorem rule_423f8109b586_4 (e : Evidence) :
    review check_423f8109b586_4 e = .missing ↔ gap check_423f8109b586_4 e :=
  gap_iff check_423f8109b586_4 e
example : tests check_423f8109b586_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文节选
第九条（节选）　城市管理、住房和城乡建设、水务、公安、交通运输、经济和信息化、民政等部门应当加强城市市政设施、环卫设施、公共交通、给排水、防洪排涝、地下管网、公共信息标志标识等城市公用设施的管理，
加强工作
-/
def check_44fc5c5e9d0f_9 : Rule := ⟨"城市管理、住房和城乡建设、水务、公安、交通运输、经济和信息化、民政等部门", .strengthen, "城市市政设施、环卫设施、公共交通、给排水、防洪排涝、地下管网、公共信息标志标识等城市公用设施的管理"⟩
theorem rule_44fc5c5e9d0f_9 (e : Evidence) :
    review check_44fc5c5e9d0f_9 e = .missing ↔ gap check_44fc5c5e9d0f_9 e :=
  gap_iff check_44fc5c5e9d0f_9 e
example : tests check_44fc5c5e9d0f_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德阳市孝文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d
原文节选
第十八条（节选）　市、县（市、区）人民政府应当加强孝文化作品、产品的知识产权保护。
加强工作
-/
def check_14dd5fec70dc_18 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "孝文化作品、产品的知识产权保护"⟩
theorem rule_14dd5fec70dc_18 (e : Evidence) :
    review check_14dd5fec70dc_18 e = .missing ↔ gap check_14dd5fec70dc_18 e :=
  gap_iff check_14dd5fec70dc_18 e
example : tests check_14dd5fec70dc_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文节选
第十四条（节选）　公民应当加强学习教育，
加强工作
-/
def check_75944c281c74_14 : Rule := ⟨"公民", .strengthen, "学习教育"⟩
theorem rule_75944c281c74_14 (e : Evidence) :
    review check_75944c281c74_14 e = .missing ↔ gap check_75944c281c74_14 e :=
  gap_iff check_75944c281c74_14 e
example : tests check_75944c281c74_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文节选
第三十四条（节选）　市、县（市、区）人民政府及其有关部门应当加强文明行为日常宣传工作，
加强工作
-/
def check_75944c281c74_34 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "文明行为日常宣传工作"⟩
theorem rule_75944c281c74_34 (e : Evidence) :
    review check_75944c281c74_34 e = .missing ↔ gap check_75944c281c74_34 e :=
  gap_iff check_75944c281c74_34 e
example : tests check_75944c281c74_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德阳市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d
原文节选
第五条（节选）　居民委员会应当组织社区居民制定居民公约、居民自治章程，
组织活动
-/
def check_62f0ed91e0b8_5 : Rule := ⟨"居民委员会", .organize, "社区居民制定居民公约、居民自治章程"⟩
theorem rule_62f0ed91e0b8_5 (e : Evidence) :
    review check_62f0ed91e0b8_5 e = .missing ↔ gap check_62f0ed91e0b8_5 e :=
  gap_iff check_62f0ed91e0b8_5 e
example : tests check_62f0ed91e0b8_5 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文节选
第五条（节选）　德阳市、绵竹市人民政府应当加强组织领导，
加强工作
-/
def check_2ce8be850ce8_5 : Rule := ⟨"德阳市、绵竹市人民政府", .strengthen, "组织领导"⟩
theorem rule_2ce8be850ce8_5 (e : Evidence) :
    review check_2ce8be850ce8_5 e = .missing ↔ gap check_2ce8be850ce8_5 e :=
  gap_iff check_2ce8be850ce8_5 e
example : tests check_2ce8be850ce8_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文节选
第十五条（节选）　市、县（市、区）人民政府应当加强绵竹年画宣传推广，
加强工作
-/
def check_2ce8be850ce8_15 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "绵竹年画宣传推广"⟩
theorem rule_2ce8be850ce8_15 (e : Evidence) :
    review check_2ce8be850ce8_15 e = .missing ↔ gap check_2ce8be850ce8_15 e :=
  gap_iff check_2ce8be850ce8_15 e
example : tests check_2ce8be850ce8_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
