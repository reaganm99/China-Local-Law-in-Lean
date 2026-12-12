import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第十六条（节选）　建设单位、物业服务人应当向业主大会筹备组提供业主清册、物业建筑的基本资料、已筹集的专项维修资金清册等有关文件资料，并在物业管理区域提供相应的人力、场地支持，
并列行为核对
-/
def check_a0526a89e243_16 : Rule := ⟨"建设单位、物业服务人", "向业主大会筹备组提供业主清册、物业建筑的基本资料、已筹集的专项维修资金清册等有关文件资料", .none, "在物业管理区域提供相应的人力、场地支持"⟩
theorem rule_a0526a89e243_16 (e : Evidence) :
    review check_a0526a89e243_16 e = .met ↔ fulfilled check_a0526a89e243_16 e :=
  met_iff check_a0526a89e243_16 e
example : tests check_a0526a89e243_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第四十条（节选）　建设单位应当在销售物业时，将临时管理规约向物业买受人明示，并予以说明。
并列行为核对
-/
def check_a0526a89e243_40 : Rule := ⟨"建设单位", "在销售物业时，将临时管理规约向物业买受人明示", .none, "予以说明"⟩
theorem rule_a0526a89e243_40 (e : Evidence) :
    review check_a0526a89e243_40 e = .met ↔ fulfilled check_a0526a89e243_40 e :=
  met_iff check_a0526a89e243_40 e
example : tests check_a0526a89e243_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第二十七条（节选）　向市人民代表大会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_7c8889f3aa24_27 : Rule := ⟨"向市人民代表大会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_7c8889f3aa24_27 (e : Evidence) :
    review check_7c8889f3aa24_27 e = .met ↔ fulfilled check_7c8889f3aa24_27 e :=
  met_iff check_7c8889f3aa24_27 e
example : tests check_7c8889f3aa24_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第四十一条（节选）　向市人民代表大会常务委员会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_7c8889f3aa24_41 : Rule := ⟨"向市人民代表大会常务委员会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_7c8889f3aa24_41 (e : Evidence) :
    review check_7c8889f3aa24_41 e = .met ↔ fulfilled check_7c8889f3aa24_41 e :=
  met_iff check_7c8889f3aa24_41 e
example : tests check_7c8889f3aa24_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文节选
第十条（节选）　施工单位应当确保扬尘污染防治经费专款专用，并制定具体的施工扬尘污染防治措施实施方案，
并列行为核对
-/
def check_0657ce3964f6_10 : Rule := ⟨"施工单位", "确保扬尘污染防治经费专款专用", .none, "制定具体的施工扬尘污染防治措施实施方案"⟩
theorem rule_0657ce3964f6_10 (e : Evidence) :
    review check_0657ce3964f6_10 e = .met ↔ fulfilled check_0657ce3964f6_10 e :=
  met_iff check_0657ce3964f6_10 e
example : tests check_0657ce3964f6_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文节选
第十三条（节选）　混凝土搅拌站出口及场区地面应当进行硬化处理，并加强清扫、洒水。
并列行为核对
-/
def check_0657ce3964f6_13 : Rule := ⟨"混凝土搅拌站出口及场区地面", "进行硬化处理", .none, "加强清扫、洒水"⟩
theorem rule_0657ce3964f6_13 (e : Evidence) :
    review check_0657ce3964f6_13 e = .met ↔ fulfilled check_0657ce3964f6_13 e :=
  met_iff check_0657ce3964f6_13 e
example : tests check_0657ce3964f6_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第十三条（节选）　商品生产者、销售者应当遵循节约资源、保护生态环境原则，严格执行限制产品过度包装的标准和要求，减少一次性包装材料的过度使用和包装废物的产生，并对列入国家强制回收目录的产品和包装物按照规定予以标注和回收。
并列行为核对
-/
def check_f77949ce1559_13 : Rule := ⟨"商品生产者、销售者", "遵循节约资源、保护生态环境原则，严格执行限制产品过度包装的标准和要求，减少一次性包装材料的过度使用和包装废物的产生", .none, "对列入国家强制回收目录的产品和包装物按照规定予以标注和回收"⟩
theorem rule_f77949ce1559_13 (e : Evidence) :
    review check_f77949ce1559_13 e = .met ↔ fulfilled check_f77949ce1559_13 e :=
  met_iff check_f77949ce1559_13 e
example : tests check_f77949ce1559_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第三十三条（节选）　市、县（市、区）人民政府自然资源等有关部门应当将城乡生活垃圾处理专项规划中确定的环境卫生设施用地和生活垃圾处理设施用地，纳入详细规划，并依法向社会公布。
并列依据核对
-/
def check_f77949ce1559_33 : Rule := ⟨"市、县（市、区）人民政府自然资源等有关部门", "将城乡生活垃圾处理专项规划中确定的环境卫生设施用地和生活垃圾处理设施用地，纳入详细规划", .legalBasis "依法", "向社会公布"⟩
theorem rule_f77949ce1559_33 (e : Evidence) :
    review check_f77949ce1559_33 e = .met ↔ fulfilled check_f77949ce1559_33 e :=
  met_iff check_f77949ce1559_33 e
example : tests check_f77949ce1559_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
