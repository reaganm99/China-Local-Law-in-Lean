import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第七条（节选）　市人民代表大会专门委员会、市人大常委会工作机构应当在每年十二月底前，向市人大常委会书面提出下一年度执法检查建议，经市人大常委会主任会议批准后列入执法检查年度计划并组织实施。
并列行为核对
-/
def check_a497df2b440f_7 : Rule := ⟨"市人民代表大会专门委员会、市人大常委会工作机构", "在每年十二月底前，向市人大常委会书面提出下一年度执法检查建议，经市人大常委会主任会议批准后列入执法检查年度计划", .none, "组织实施"⟩
theorem rule_a497df2b440f_7 (e : Evidence) :
    review check_a497df2b440f_7 e = .met ↔ fulfilled check_a497df2b440f_7 e :=
  met_iff check_a497df2b440f_7 e
example : tests check_a497df2b440f_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第四十四条（节选）　常务委员会会议通过的决议、决定、人事任免事项等和自治区人大常委会批准的地方性法规，应当在《日喀则日报》、日喀则人大微信公众号等媒体上公布，并在常务委员会公报上刊登。
并列行为核对
-/
def check_f515d6b96ae2_44 : Rule := ⟨"常务委员会会议通过的决议、决定、人事任免事项等和自治区人大常委会批准的地方性法规，", "在《日喀则日报》、日喀则人大微信公众号等媒体上公布", .none, "在常务委员会公报上刊登"⟩
theorem rule_f515d6b96ae2_44 (e : Evidence) :
    review check_f515d6b96ae2_44 e = .met ↔ fulfilled check_f515d6b96ae2_44 e :=
  met_iff check_f515d6b96ae2_44 e
example : tests check_f515d6b96ae2_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第八条（节选）　新闻媒体应当采取多种形式开展雅鲁藏布江生态保护的宣传，并依法开展舆论监督。
并列依据核对
-/
def check_9b3688ca4533_8 : Rule := ⟨"新闻媒体", "采取多种形式开展雅鲁藏布江生态保护的宣传", .legalBasis "依法", "开展舆论监督"⟩
theorem rule_9b3688ca4533_8 (e : Evidence) :
    review check_9b3688ca4533_8 e = .met ↔ fulfilled check_9b3688ca4533_8 e :=
  met_iff check_9b3688ca4533_8 e
example : tests check_9b3688ca4533_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第三十九条（节选）　市、雅鲁藏布江流域县（区）人民政府应当组织有关部门并鼓励公益组织对雅鲁藏布江干流、支流的漂浮物进行拦截打捞。
并列行为核对
-/
def check_9b3688ca4533_39 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", "组织有关部门", .none, "鼓励公益组织对雅鲁藏布江干流、支流的漂浮物进行拦截打捞"⟩
theorem rule_9b3688ca4533_39 (e : Evidence) :
    review check_9b3688ca4533_39 e = .met ↔ fulfilled check_9b3688ca4533_39 e :=
  met_iff check_9b3688ca4533_39 e
example : tests check_9b3688ca4533_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
