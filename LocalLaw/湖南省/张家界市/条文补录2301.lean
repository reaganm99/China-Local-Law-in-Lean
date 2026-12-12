import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第四十二条（节选）　提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_97552dd6ac9a_42 : Rule := ⟨"提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_97552dd6ac9a_42 (e : Evidence) :
    review check_97552dd6ac9a_42 e = .met ↔ fulfilled check_97552dd6ac9a_42 e :=
  met_iff check_97552dd6ac9a_42 e
example : tests check_97552dd6ac9a_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第二十一条（节选）　矿山应当实施分区作业，采用先进工艺、设置除尘设施等措施，防治采矿场、砂石厂、尾矿库、排岩场的扬尘污染，并制定生态治理方案；
并列行为核对
-/
def check_9cc4ad6b4b80_21 : Rule := ⟨"矿山", "实施分区作业，采用先进工艺、设置除尘设施等措施，防治采矿场、砂石厂、尾矿库、排岩场的扬尘污染", .none, "制定生态治理方案"⟩
theorem rule_9cc4ad6b4b80_21 (e : Evidence) :
    review check_9cc4ad6b4b80_21 e = .met ↔ fulfilled check_9cc4ad6b4b80_21 e :=
  met_iff check_9cc4ad6b4b80_21 e
example : tests check_9cc4ad6b4b80_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第二十二条（节选）　从事石材建材加工等活动，应当设置封闭车间，并采取洒水、喷淋等防尘措施，
并列行为核对
-/
def check_9cc4ad6b4b80_22 : Rule := ⟨"从事石材建材加工等活动，", "设置封闭车间", .none, "采取洒水、喷淋等防尘措施"⟩
theorem rule_9cc4ad6b4b80_22 (e : Evidence) :
    review check_9cc4ad6b4b80_22 e = .met ↔ fulfilled check_9cc4ad6b4b80_22 e :=
  met_iff check_9cc4ad6b4b80_22 e
example : tests check_9cc4ad6b4b80_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《张家界市景区无障碍环境建设规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a6d5c33a117da
原文节选
第九条（节选）　演艺型景区应当在疏散口及通道附近设置轮椅席位，轮椅席位处地面上应施划无障碍标识，并配备陪护席位。
并列行为核对
-/
def check_50eba88030dc_9 : Rule := ⟨"演艺型景区", "在疏散口及通道附近设置轮椅席位，轮椅席位处地面上应施划无障碍标识", .none, "配备陪护席位"⟩
theorem rule_50eba88030dc_9 (e : Evidence) :
    review check_50eba88030dc_9 e = .met ↔ fulfilled check_50eba88030dc_9 e :=
  met_iff check_50eba88030dc_9 e
example : tests check_50eba88030dc_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
