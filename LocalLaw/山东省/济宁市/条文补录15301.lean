import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第四十七条（节选）　人民法院、人民检察院和公安机关依法需要对市场主体及其法定代表人、主要管理人员的涉案财物采取查封、扣押、冻结等强制措施的，不得超权限、超范围、超数额、超时限，并有效保护利害关系人的合法权益，减少对市场主体正常生产经营的不利影响。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_51c0390a6eaf_47 : Rule :=
  ⟨"人民法院、人民检察院和公安机关依法需要对市场主体及其法定代表人、主要管理人员的涉案财物采取查封、扣押、冻结等强制措施的，", "本分句依上下文确定的适用主体", "", "超权限、超范围、超数额、超时限，并有效保护利害关系人的合法权益，减少对市场主体正常生产经营的不利影响", .ban⟩
theorem rule_51c0390a6eaf_47 (e : Evidence) :
    review check_51c0390a6eaf_47 e = outcome check_51c0390a6eaf_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_51c0390a6eaf_47.context = .yes ∧ e.party check_51c0390a6eaf_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51c0390a6eaf_47.action = .yes ∧ qualification check_51c0390a6eaf_47 e = .yes :=
  review_iff check_51c0390a6eaf_47 e
example : tests check_51c0390a6eaf_47 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第八条（节选）　本行政区域内，具有历史、艺术、科学价值的不可移动文物，应当依照《中华人民共和国文物保护法》的规定，核定公布为文物保护单位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7ab21dc29727_8 : Rule :=
  ⟨"本行政区域内，具有历史、艺术、科学价值的不可移动文物，", "本分句依上下文确定的适用主体", "", "依照《中华人民共和国文物保护法》的规定，核定公布为文物保护单位", .duty⟩
theorem rule_7ab21dc29727_8 (e : Evidence) :
    review check_7ab21dc29727_8 e = outcome check_7ab21dc29727_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ab21dc29727_8.context = .yes ∧ e.party check_7ab21dc29727_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ab21dc29727_8.action = .yes ∧ qualification check_7ab21dc29727_8 e = .yes :=
  review_iff check_7ab21dc29727_8 e
example : tests check_7ab21dc29727_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第十五条（节选）　公共交通、行政办公、旅游景点、医院、高校、商业金融等场所的所有者和管理者，应当提高无线网络覆盖率，优化网络服务质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9749cb09df81_15 : Rule :=
  ⟨"公共交通、行政办公、旅游景点、医院、高校、商业金融等场所的所有者和管理者，", "本分句依上下文确定的适用主体", "", "提高无线网络覆盖率，优化网络服务质量", .duty⟩
theorem rule_9749cb09df81_15 (e : Evidence) :
    review check_9749cb09df81_15 e = outcome check_9749cb09df81_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_9749cb09df81_15.context = .yes ∧ e.party check_9749cb09df81_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9749cb09df81_15.action = .yes ∧ qualification check_9749cb09df81_15 e = .yes :=
  review_iff check_9749cb09df81_15 e
example : tests check_9749cb09df81_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当对自然退化和遭到破坏的湿地进行科学评估，采取栖息地营造、野生生物恢复、水源补充、水体交换、退耕（垦、渔）还湿、污染控制、生物防控等措施进行修复，防止湿地面积减少和生态功能退化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_037a28b8c8f0_28 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "对自然退化和遭到破坏的湿地进行科学评估，采取栖息地营造、野生生物恢复、水源补充、水体交换、退耕（垦、渔）还湿、污染控制、生物防控等措施进行修复，防止湿地面积减少和生态功能退化", .duty⟩
theorem rule_037a28b8c8f0_28 (e : Evidence) :
    review check_037a28b8c8f0_28 e = outcome check_037a28b8c8f0_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_037a28b8c8f0_28.context = .yes ∧ e.party check_037a28b8c8f0_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_037a28b8c8f0_28.action = .yes ∧ qualification check_037a28b8c8f0_28 e = .yes :=
  review_iff check_037a28b8c8f0_28 e
example : tests check_037a28b8c8f0_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当采取有效措施，加强对河流、湖泊、水库、运河、湿地等地表水体水生生物多样性的保护，维持水生态平衡。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_037a28b8c8f0_29 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "采取有效措施，加强对河流、湖泊、水库、运河、湿地等地表水体水生生物多样性的保护，维持水生态平衡", .duty⟩
theorem rule_037a28b8c8f0_29 (e : Evidence) :
    review check_037a28b8c8f0_29 e = outcome check_037a28b8c8f0_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_037a28b8c8f0_29.context = .yes ∧ e.party check_037a28b8c8f0_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_037a28b8c8f0_29.action = .yes ∧ qualification check_037a28b8c8f0_29 e = .yes :=
  review_iff check_037a28b8c8f0_29 e
example : tests check_037a28b8c8f0_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济宁市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174422bdb0b00d9
原文节选
第十六条（节选）　物业服务企业应当督促物业服务区域内的业主遵守本条例的规定，并做好提醒和相关防范工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_99903a929475_16 : Rule :=
  ⟨"物业服务企业", "物业服务企业", "", "督促物业服务区域内的业主遵守本条例的规定，并做好提醒和相关防范工作", .duty⟩
theorem rule_99903a929475_16 (e : Evidence) :
    review check_99903a929475_16 e = outcome check_99903a929475_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_99903a929475_16.context = .yes ∧ e.party check_99903a929475_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99903a929475_16.action = .yes ∧ qualification check_99903a929475_16 e = .yes :=
  review_iff check_99903a929475_16 e
example : tests check_99903a929475_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
