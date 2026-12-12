import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第六十四条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供注释稿等必要的参阅资料。
并列行为核对
-/
def check_6a4070e826e5_64 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供注释稿等必要的参阅资料"⟩
theorem rule_6a4070e826e5_64 (e : Evidence) :
    review check_6a4070e826e5_64 e = .met ↔ fulfilled check_6a4070e826e5_64 e :=
  met_iff check_6a4070e826e5_64 e
example : tests check_6a4070e826e5_64 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文节选
第十三条（节选）　市自然资源主管部门应当严格审查工程建设项目绿地规划指标并监督实施。
并列行为核对
-/
def check_cbc12a4c2d66_13 : Rule := ⟨"市自然资源主管部门", "严格审查工程建设项目绿地规划指标", .none, "监督实施"⟩
theorem rule_cbc12a4c2d66_13 (e : Evidence) :
    review check_cbc12a4c2d66_13 e = .met ↔ fulfilled check_cbc12a4c2d66_13 e :=
  met_iff check_cbc12a4c2d66_13 e
example : tests check_cbc12a4c2d66_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第七条（节选）　新闻媒体应当开展镜泊湖水生态环境保护的宣传报道，并依法对违法行为进行舆论监督。
并列依据核对
-/
def check_7621443fc67e_7 : Rule := ⟨"新闻媒体", "开展镜泊湖水生态环境保护的宣传报道", .legalBasis "依法", "对违法行为进行舆论监督"⟩
theorem rule_7621443fc67e_7 (e : Evidence) :
    review check_7621443fc67e_7 e = .met ↔ fulfilled check_7621443fc67e_7 e :=
  met_iff check_7621443fc67e_7 e
example : tests check_7621443fc67e_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
