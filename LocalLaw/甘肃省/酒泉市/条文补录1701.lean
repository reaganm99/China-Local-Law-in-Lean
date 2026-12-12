import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对住宅物业管理服务工作的领导，
加强工作
-/
def check_a0ee6a018fa7_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对住宅物业管理服务工作的领导"⟩
theorem rule_a0ee6a018fa7_4 (e : Evidence) :
    review check_a0ee6a018fa7_4 e = .missing ↔ gap check_a0ee6a018fa7_4 e :=
  gap_iff check_a0ee6a018fa7_4 e
example : tests check_a0ee6a018fa7_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《酒泉市农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a
原文节选
第八条（节选）　检察机关、审判机关应当加强依法打击惩治破坏农田防护林违法犯罪力度。
加强工作
-/
def check_e13c6e9a5fe4_8 : Rule := ⟨"检察机关、审判机关", .strengthen, "依法打击惩治破坏农田防护林违法犯罪力度"⟩
theorem rule_e13c6e9a5fe4_8 (e : Evidence) :
    review check_e13c6e9a5fe4_8 e = .missing ↔ gap check_e13c6e9a5fe4_8 e :=
  gap_iff check_e13c6e9a5fe4_8 e
example : tests check_e13c6e9a5fe4_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《酒泉市农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a
原文节选
第九条（节选）　市、县（市、区）人民政府相关部门应当加强农田防护林保护法律法规和政策的宣传教育，
加强工作
-/
def check_e13c6e9a5fe4_9 : Rule := ⟨"市、县（市、区）人民政府相关部门", .strengthen, "农田防护林保护法律法规和政策的宣传教育"⟩
theorem rule_e13c6e9a5fe4_9 (e : Evidence) :
    review check_e13c6e9a5fe4_9 e = .missing ↔ gap check_e13c6e9a5fe4_9 e :=
  gap_iff check_e13c6e9a5fe4_9 e
example : tests check_e13c6e9a5fe4_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《酒泉市农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当组织做好农田防护林的火灾预防、扑救和处置工作。
组织活动
-/
def check_e13c6e9a5fe4_24 : Rule := ⟨"市、县（市、区）人民政府", .organize, "做好农田防护林的火灾预防、扑救和处置工作"⟩
theorem rule_e13c6e9a5fe4_24 (e : Evidence) :
    review check_e13c6e9a5fe4_24 e = .missing ↔ gap check_e13c6e9a5fe4_24 e :=
  gap_iff check_e13c6e9a5fe4_24 e
example : tests check_e13c6e9a5fe4_24 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文节选
第二十六条（节选）　生态环境主管部门应当组织开展城市扬尘来源调查采集工作，
组织开展活动
-/
def check_7b82deb6ddfb_26 : Rule := ⟨"生态环境主管部门", .organizeConduct, "城市扬尘来源调查采集工作"⟩
theorem rule_7b82deb6ddfb_26 (e : Evidence) :
    review check_7b82deb6ddfb_26 e = .missing ↔ gap check_7b82deb6ddfb_26 e :=
  gap_iff check_7b82deb6ddfb_26 e
example : tests check_7b82deb6ddfb_26 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第八条（节选）　市、县（市、区）人民政府应当组织住房和城乡建设、交通运输、公安机关交通管理等部门，
组织活动
-/
def check_dd769864939c_8 : Rule := ⟨"市、县（市、区）人民政府", .organize, "住房和城乡建设、交通运输、公安机关交通管理等部门"⟩
theorem rule_dd769864939c_8 (e : Evidence) :
    review check_dd769864939c_8 e = .missing ↔ gap check_dd769864939c_8 e :=
  gap_iff check_dd769864939c_8 e
example : tests check_dd769864939c_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
