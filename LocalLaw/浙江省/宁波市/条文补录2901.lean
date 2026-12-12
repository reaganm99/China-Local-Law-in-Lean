import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第三十八条（节选）　协商不成，任何一方都可以向有管辖权的人力资源和社会保障主管部门申请协调处理。
可选程序对象核对
-/
def check_724d51797d69_38 : Rule := ⟨"协商不成，任何一方都", .permission, none, "有管辖权的人力资源和社会保障主管部门", "申请", "协调处理"⟩
theorem rule_724d51797d69_38 (e : Evidence) (c : Claim) :
    review check_724d51797d69_38 e c = .matched ↔ matchesRule check_724d51797d69_38 e c :=
  matches_iff check_724d51797d69_38 e c
example : tests check_724d51797d69_38 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第十六条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_ff1c158752a9_16 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_ff1c158752a9_16 (e : Evidence) (c : Claim) :
    review check_ff1c158752a9_16 e c = .matched ↔ matchesRule check_ff1c158752a9_16 e c :=
  matches_iff check_ff1c158752a9_16 e c
example : tests check_ff1c158752a9_16 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第二十八条（节选）　主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_ff1c158752a9_28 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_ff1c158752a9_28 (e : Evidence) (c : Claim) :
    review check_ff1c158752a9_28 e c = .matched ↔ matchesRule check_ff1c158752a9_28 e c :=
  matches_iff check_ff1c158752a9_28 e c
example : tests check_ff1c158752a9_28 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第十一条（节选）　任何单位和个人都可以向市住房和城乡建设主管部门提出将具有保护价值的对象列入保护名录的建议。
可选程序对象核对
-/
def check_584f3ba643b1_11 : Rule := ⟨"任何单位和个人都", .permission, none, "市住房和城乡建设主管部门", "提出", "将具有保护价值的对象列入保护名录的建议"⟩
theorem rule_584f3ba643b1_11 (e : Evidence) (c : Claim) :
    review check_584f3ba643b1_11 e c = .matched ↔ matchesRule check_584f3ba643b1_11 e c :=
  matches_iff check_584f3ba643b1_11 e c
example : tests check_584f3ba643b1_11 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第二十一条（节选）　新建、改（扩）建城市绿地，依照《中华人民共和国城乡规划法》等法律法规的规定需要办理建设工程规划许可证的，建设单位应当向城乡规划行政主管部门申请办理。
义务接收对象核对
-/
def check_ff74d3ef57ae_21 : Rule := ⟨"新建、改（扩）建城市绿地，依照《中华人民共和国城乡规划法》等法律法规的规定需要办理建设工程规划许可证的，建设单位", .obligation, none, "城乡规划行政主管部门", "申请", "办理"⟩
theorem rule_ff74d3ef57ae_21 (e : Evidence) (c : Claim) :
    review check_ff74d3ef57ae_21 e c = .matched ↔ matchesRule check_ff74d3ef57ae_21 e c :=
  matches_iff check_ff74d3ef57ae_21 e c
example : tests check_ff74d3ef57ae_21 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第十七条（节选）　船舶经营者应当向污染物接收单位提供污染物的名称、性质和数量等相关资料，
义务接收对象核对
-/
def check_28c97f0a803d_17 : Rule := ⟨"船舶经营者", .obligation, none, "污染物接收单位", "提供", "污染物的名称、性质和数量等相关资料"⟩
theorem rule_28c97f0a803d_17 (e : Evidence) (c : Claim) :
    review check_28c97f0a803d_17 e c = .matched ↔ matchesRule check_28c97f0a803d_17 e c :=
  matches_iff check_28c97f0a803d_17 e c
example : tests check_28c97f0a803d_17 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
