import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第十九条（节选）　市人大常委会在一次会议中进行任职和免职表决时，就同一职务应当先进行免职项的表决，后进行任命项的表决。
事项发生阶段核对
-/
def check_9fe493ce44e8_19 : Rule :=
  ⟨"市人大常委会在一次会议中进行任职和免职表决", .during, "就同一职务", .duty, "先进行免职项的表决，后进行任命项的表决"⟩
theorem rule_9fe493ce44e8_19 (e : Evidence) :
    (review check_9fe493ce44e8_19 e = .missing ∨ review check_9fe493ce44e8_19 e = .prohibited) ↔
    conflict check_9fe493ce44e8_19 e := conflict_iff check_9fe493ce44e8_19 e
example : tests check_9fe493ce44e8_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第二十五条（节选）　合并、增设和名称改变的机构，其工作人员需由市人大常委会任命的，提请机关在提请任命时应当附上级机关批准合并、增设机构和机构名称改变的文件。
条件与规范方向核对
-/
def check_9fe493ce44e8_25 : Rule :=
  ⟨"合并、增设和名称改变的机构，其工作人员需由市人大常委会任命", .condition, "提请机关在提请任命时", .duty, "附上级机关批准合并、增设机构和机构名称改变的文件"⟩
theorem rule_9fe493ce44e8_25 (e : Evidence) :
    (review check_9fe493ce44e8_25 e = .missing ∨ review check_9fe493ce44e8_25 e = .prohibited) ↔
    conflict check_9fe493ce44e8_25 e := conflict_iff check_9fe493ce44e8_25 e
example : tests check_9fe493ce44e8_25 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第十六条（节选）　所提议案不属于市人民代表大会职权范围内的，不符合议案基本要求的，不足法定联名人数的，应当作为建议、批评和意见办理。
条件与规范方向核对
-/
def check_d7a4c312e6e7_16 : Rule :=
  ⟨"所提议案不属于市人民代表大会职权范围内的，不符合议案基本要求的，不足法定联名人数", .condition, "", .duty, "作为建议、批评和意见办理"⟩
theorem rule_d7a4c312e6e7_16 (e : Evidence) :
    (review check_d7a4c312e6e7_16 e = .missing ∨ review check_d7a4c312e6e7_16 e = .prohibited) ↔
    conflict check_d7a4c312e6e7_16 e := conflict_iff check_d7a4c312e6e7_16 e
example : tests check_d7a4c312e6e7_16 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第八十二条（节选）　逾期不改正的，可以拆除。
条件与规范方向核对
-/
def check_f61218c63b89_82 : Rule :=
  ⟨"逾期不改正", .condition, "", .option, "拆除"⟩
theorem rule_f61218c63b89_82 (e : Evidence) :
    (review check_f61218c63b89_82 e = .missing ∨ review check_f61218c63b89_82 e = .prohibited) ↔
    conflict check_f61218c63b89_82 e := conflict_iff check_f61218c63b89_82 e
example : tests check_f61218c63b89_82 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文节选
第二十五条（节选）　开发矿产资源或者建设地下工程，因疏干排水导致地下水水位下降、水源枯竭或者地面塌陷的，采矿单位或者建设单位应当采取补救措施；
条件与规范方向核对
-/
def check_d55b51104188_25 : Rule :=
  ⟨"开发矿产资源或者建设地下工程，因疏干排水导致地下水水位下降、水源枯竭或者地面塌陷", .condition, "采矿单位或者建设单位", .duty, "采取补救措施"⟩
theorem rule_d55b51104188_25 (e : Evidence) :
    (review check_d55b51104188_25 e = .missing ∨ review check_d55b51104188_25 e = .prohibited) ↔
    conflict check_d55b51104188_25 e := conflict_iff check_d55b51104188_25 e
example : tests check_d55b51104188_25 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《大同市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
原文节选
第十三条（节选）　在林区采伐林木的，采伐方案中应当有水土保持措施。
条件与规范方向核对
-/
def check_361576ddd06d_13 : Rule :=
  ⟨"在林区采伐林木", .condition, "采伐方案中", .duty, "有水土保持措施"⟩
theorem rule_361576ddd06d_13 (e : Evidence) :
    (review check_361576ddd06d_13 e = .missing ∨ review check_361576ddd06d_13 e = .prohibited) ↔
    conflict check_361576ddd06d_13 e := conflict_iff check_361576ddd06d_13 e
example : tests check_361576ddd06d_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第五十七条（节选）　物业服务企业未能履行物业服务合同的约定，导致业主人身、财产安全受到损害的，应当依法承担相应的法律责任。
条件与规范方向核对
-/
def check_e3545483c009_57 : Rule :=
  ⟨"物业服务企业未能履行物业服务合同的约定，导致业主人身、财产安全受到损害", .condition, "", .duty, "依法承担相应的法律责任"⟩
theorem rule_e3545483c009_57 (e : Evidence) :
    (review check_e3545483c009_57 e = .missing ∨ review check_e3545483c009_57 e = .prohibited) ↔
    conflict check_e3545483c009_57 e := conflict_iff check_e3545483c009_57 e
example : tests check_e3545483c009_57 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文节选
第三十条（节选）　违法执法行为给当事人造成损失的，赔偿义务机关依照《中华人民共和国国家赔偿法》的规定予以赔偿后，应当责令违法执法的责任人承担部分或者全部赔偿费用。
事项发生阶段核对
-/
def check_5fe93e8bc769_30 : Rule :=
  ⟨"违法执法行为给当事人造成损失的，赔偿义务机关依照《中华人民共和国国家赔偿法》的规定予以赔偿", .after, "", .duty, "责令违法执法的责任人承担部分或者全部赔偿费用"⟩
theorem rule_5fe93e8bc769_30 (e : Evidence) :
    (review check_5fe93e8bc769_30 e = .missing ∨ review check_5fe93e8bc769_30 e = .prohibited) ↔
    conflict check_5fe93e8bc769_30 e := conflict_iff check_5fe93e8bc769_30 e
example : tests check_5fe93e8bc769_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第十二条（节选）　确实需要临时建设的，应当经审核批准后方可建设，并在规定的使用期满后拆除，恢复环境原貌。
条件与规范方向核对
-/
def check_3c85cd6c83a1_12 : Rule :=
  ⟨"确实需要临时建设", .condition, "", .duty, "经审核批准后方可建设，并在规定的使用期满后拆除，恢复环境原貌"⟩
theorem rule_3c85cd6c83a1_12 (e : Evidence) :
    (review check_3c85cd6c83a1_12 e = .missing ∨ review check_3c85cd6c83a1_12 e = .prohibited) ↔
    conflict check_3c85cd6c83a1_12 e := conflict_iff check_3c85cd6c83a1_12 e
example : tests check_3c85cd6c83a1_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
