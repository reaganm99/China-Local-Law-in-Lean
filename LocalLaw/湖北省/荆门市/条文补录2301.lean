import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第五十四条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_fcaf3647d60e_54 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_fcaf3647d60e_54 (e : Evidence) :
    review check_fcaf3647d60e_54 e = .met ↔ fulfilled check_fcaf3647d60e_54 e :=
  met_iff check_fcaf3647d60e_54 e
example : tests check_fcaf3647d60e_54 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第五十九条（节选）　地方性法规通过后，有关地方性法规实施机关应当起草地方性法规实施工作方案，明确责任主体、工作任务、完成时限等内容，并征求法制委员会、有关专门委员会、常务委员会有关工作机构和相关单位的意见，
并列行为核对
-/
def check_fcaf3647d60e_59 : Rule := ⟨"地方性法规通过后，有关地方性法规实施机关", "起草地方性法规实施工作方案，明确责任主体、工作任务、完成时限等内容", .none, "征求法制委员会、有关专门委员会、常务委员会有关工作机构和相关单位的意见"⟩
theorem rule_fcaf3647d60e_59 (e : Evidence) :
    review check_fcaf3647d60e_59 e = .met ↔ fulfilled check_fcaf3647d60e_59 e :=
  met_iff check_fcaf3647d60e_59 e
example : tests check_fcaf3647d60e_59 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第三十条（节选）　畜禽养殖专业户应当将畜禽养殖废弃物资源化利用情况记入养殖记录，并保证养殖记录内容完整、真实。
并列行为核对
-/
def check_ac4e1145cbad_30 : Rule := ⟨"畜禽养殖专业户", "将畜禽养殖废弃物资源化利用情况记入养殖记录", .none, "保证养殖记录内容完整、真实"⟩
theorem rule_ac4e1145cbad_30 (e : Evidence) :
    review check_ac4e1145cbad_30 e = .met ↔ fulfilled check_ac4e1145cbad_30 e :=
  met_iff check_ac4e1145cbad_30 e
example : tests check_ac4e1145cbad_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文节选
第十二条（节选）　同意加装电梯的业主之间，应当就加装电梯资金筹集、设计施工、竣工验收、维护保养等事宜进行协商，形成一致意见并签订书面协议。
并列行为核对
-/
def check_4f107cc1857d_12 : Rule := ⟨"同意加装电梯的业主之间，", "就加装电梯资金筹集、设计施工、竣工验收、维护保养等事宜进行协商，形成一致意见", .none, "签订书面协议"⟩
theorem rule_4f107cc1857d_12 (e : Evidence) :
    review check_4f107cc1857d_12 e = .met ↔ fulfilled check_4f107cc1857d_12 e :=
  met_iff check_4f107cc1857d_12 e
example : tests check_4f107cc1857d_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《荆门市苏家垄遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83
原文节选
第十八条（节选）　荆门市、京山市人民政府应当支持创建苏家垄国家考古遗址公园，并按照有关规划要求，
并列行为核对
-/
def check_4fc121543f21_18 : Rule := ⟨"荆门市、京山市人民政府", "支持创建苏家垄国家考古遗址公园", .none, "按照有关规划要求"⟩
theorem rule_4fc121543f21_18 (e : Evidence) :
    review check_4fc121543f21_18 e = .met ↔ fulfilled check_4fc121543f21_18 e :=
  met_iff check_4fc121543f21_18 e
example : tests check_4fc121543f21_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
