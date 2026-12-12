import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《常德市住宅小区物业服务监督若干规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a4765291575a
原文节选
第一条（节选）　市、县（市、区）人民政府应当加强对本行政区域内物业服务监督的组织领导，
加强工作
-/
def check_205aa8142ac2_1 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域内物业服务监督的组织领导"⟩
theorem rule_205aa8142ac2_1 (e : Evidence) :
    review check_205aa8142ac2_1 e = .missing ↔ gap check_205aa8142ac2_1 e :=
  gap_iff check_205aa8142ac2_1 e
example : tests check_205aa8142ac2_1 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文节选
第二十五条（节选）　市人民政府生态环境部门应当加强水质监测点建设，
加强工作
-/
def check_9be2a5f6bec0_25 : Rule := ⟨"市人民政府生态环境部门", .strengthen, "水质监测点建设"⟩
theorem rule_9be2a5f6bec0_25 (e : Evidence) :
    review check_9be2a5f6bec0_25 e = .missing ↔ gap check_9be2a5f6bec0_25 e :=
  gap_iff check_9be2a5f6bec0_25 e
example : tests check_9be2a5f6bec0_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文节选
第十三条（节选）　城市管理、农业农村、发展改革、自然资源规划、生态环境、住房和城乡建设、商务等部门应当加强生活垃圾基础设施建设的选址、立项和审批管理。
加强工作
-/
def check_b9067eec8956_13 : Rule := ⟨"城市管理、农业农村、发展改革、自然资源规划、生态环境、住房和城乡建设、商务等部门", .strengthen, "生活垃圾基础设施建设的选址、立项和审批管理"⟩
theorem rule_b9067eec8956_13 (e : Evidence) :
    review check_b9067eec8956_13 e = .missing ↔ gap check_b9067eec8956_13 e :=
  gap_iff check_b9067eec8956_13 e
example : tests check_b9067eec8956_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
