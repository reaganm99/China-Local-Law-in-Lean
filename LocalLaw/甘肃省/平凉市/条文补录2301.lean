import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文节选
第五条（节选）　居民委员会、村民委员会、物业服务人等组织，应当协助有关行政管理部门做好养犬管理工作，并在各自的公约中对规范养犬行为作出约定，
并列行为核对
-/
def check_30107d6f4044_5 : Rule := ⟨"居民委员会、村民委员会、物业服务人等组织，", "协助有关行政管理部门做好养犬管理工作", .none, "在各自的公约中对规范养犬行为作出约定"⟩
theorem rule_30107d6f4044_5 (e : Evidence) :
    review check_30107d6f4044_5 e = .met ↔ fulfilled check_30107d6f4044_5 e :=
  met_iff check_30107d6f4044_5 e
example : tests check_30107d6f4044_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第十条（节选）　无障碍车位应当符合国家设计规范并设置专用标志。
并列行为核对
-/
def check_32af51031136_10 : Rule := ⟨"无障碍车位", "符合国家设计规范", .none, "设置专用标志"⟩
theorem rule_32af51031136_10 (e : Evidence) :
    review check_32af51031136_10 e = .met ↔ fulfilled check_32af51031136_10 e :=
  met_iff check_32af51031136_10 e
example : tests check_32af51031136_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第三十一条（节选）　政府投资建设的停车设施和道路停车泊位收取的停车服务费，应当实行电子计费并按照规定及时足额缴入财政，
并列行为核对
-/
def check_32af51031136_31 : Rule := ⟨"政府投资建设的停车设施和道路停车泊位收取的停车服务费，", "实行电子计费", .none, "按照规定及时足额缴入财政"⟩
theorem rule_32af51031136_31 (e : Evidence) :
    review check_32af51031136_31 e = .met ↔ fulfilled check_32af51031136_31 e :=
  met_iff check_32af51031136_31 e
example : tests check_32af51031136_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文节选
第九条（节选）　市、县（市、区）人民政府应当根据本行政区域内经济社会发展需要和水资源开发利用现状，按照优先保障生活饮水的原则，统筹规划、依法确定饮用水水源地，并向社会公布。
并列公开核对
-/
def check_a55d12502045_9 : Rule := ⟨"市、县（市、区）人民政府", "根据本行政区域内经济社会发展需要和水资源开发利用现状，按照优先保障生活饮水的原则，统筹规划、依法确定饮用水水源地", .audience "向社会", "公布"⟩
theorem rule_a55d12502045_9 (e : Evidence) :
    review check_a55d12502045_9 e = .met ↔ fulfilled check_a55d12502045_9 e :=
  met_iff check_a55d12502045_9 e
example : tests check_a55d12502045_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
