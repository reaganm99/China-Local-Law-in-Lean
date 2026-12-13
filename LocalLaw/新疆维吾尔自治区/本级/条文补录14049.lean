import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第二十六条（节选）　专利工作部门作出侵权行政裁决，或者人民法院作出判决后，侵权人对同一专利权再次作出相同的侵权行为，专利权人或者利害关系人请求专利工作部门处理的，专利工作部门可以直接作出责令立即停止侵权行为的行政裁决。
条件与规范方向核对
-/
def check_eed0a35e25bf_26 : Rule :=
  ⟨"专利工作部门作出侵权行政裁决，或者人民法院作出判决后，侵权人对同一专利权再次作出相同的侵权行为，专利权人或者利害关系人请求专利工作部门处理", .condition, "专利工作部门", .option, "直接作出责令立即停止侵权行为的行政裁决"⟩
theorem rule_eed0a35e25bf_26 (e : Evidence) :
    (review check_eed0a35e25bf_26 e = .missing ∨ review check_eed0a35e25bf_26 e = .prohibited) ↔
    conflict check_eed0a35e25bf_26 e := conflict_iff check_eed0a35e25bf_26 e
example : tests check_eed0a35e25bf_26 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第三十条（节选）　报告内容属于一个部门工作的，自治区人民政府可以委托有关部门的主要负责人向常务委员会报告。
条件与规范方向核对
-/
def check_f9fdba8a2601_30 : Rule :=
  ⟨"报告内容属于一个部门工作", .condition, "自治区人民政府", .option, "委托有关部门的主要负责人向常务委员会报告"⟩
theorem rule_f9fdba8a2601_30 (e : Evidence) :
    (review check_f9fdba8a2601_30 e = .missing ∨ review check_f9fdba8a2601_30 e = .prohibited) ↔
    conflict check_f9fdba8a2601_30 e := conflict_iff check_f9fdba8a2601_30 e
example : tests check_f9fdba8a2601_30 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第二十三条（节选）　人民调解员依法调解民间纠纷，受到非法干涉、打击报复、侮辱或者其他人身、财产侵害的，当地司法行政部门应当会同有关部门依法履行职责，保护人民调解员的合法权益。
条件与规范方向核对
-/
def check_9d83558788e6_23 : Rule :=
  ⟨"人民调解员依法调解民间纠纷，受到非法干涉、打击报复、侮辱或者其他人身、财产侵害", .condition, "当地司法行政部门", .duty, "会同有关部门依法履行职责，保护人民调解员的合法权益"⟩
theorem rule_9d83558788e6_23 (e : Evidence) :
    (review check_9d83558788e6_23 e = .missing ∨ review check_9d83558788e6_23 e = .prohibited) ↔
    conflict check_9d83558788e6_23 e := conflict_iff check_9d83558788e6_23 e
example : tests check_9d83558788e6_23 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第三十七条（节选）　本办法实施前签订的承包合同继续有效，但合同中关于承包期限或者收回、调整承包地的条款等与《中华人民共和国农村土地承包法》或者本办法不一致的，应当按照《中华人民共和国农村土地承包法》和本办法执行。
条件与规范方向核对
-/
def check_1a0bd231b1a7_37 : Rule :=
  ⟨"本办法实施前签订的承包合同继续有效，但合同中关于承包期限或者收回、调整承包地的条款等与《中华人民共和国农村土地承包法》或者本办法不一致", .condition, "", .duty, "按照《中华人民共和国农村土地承包法》和本办法执行"⟩
theorem rule_1a0bd231b1a7_37 (e : Evidence) :
    (review check_1a0bd231b1a7_37 e = .missing ∨ review check_1a0bd231b1a7_37 e = .prohibited) ↔
    conflict check_1a0bd231b1a7_37 e := conflict_iff check_1a0bd231b1a7_37 e
example : tests check_1a0bd231b1a7_37 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第十八条（节选）　县级以上人民政府有关部门在编制国土空间规划、重点领域或者区域发展建设规划时，应当统筹考虑气候可行性和气象灾害的风险性，按照国家和自治区的相关规定进行气候可行性论证，并把论证结果作为项目可行性研究的重要内容。
事项发生阶段核对
-/
def check_be94c747ad50_18 : Rule :=
  ⟨"县级以上人民政府有关部门在编制国土空间规划、重点领域或者区域发展建设规划", .during, "", .duty, "统筹考虑气候可行性和气象灾害的风险性，按照国家和自治区的相关规定进行气候可行性论证，并把论证结果作为项目可行性研究的重要内容"⟩
theorem rule_be94c747ad50_18 (e : Evidence) :
    (review check_be94c747ad50_18 e = .missing ∨ review check_be94c747ad50_18 e = .prohibited) ↔
    conflict check_be94c747ad50_18 e := conflict_iff check_be94c747ad50_18 e
example : tests check_be94c747ad50_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第二十一条（节选）　统计调查对象虚报、瞒报、伪造、篡改统计资料或者拒报、屡次迟报统计资料的，由县级以上人民政府统计机构责令改正，并给予通报批评，情节较重的，可以对负有直接责任的主管人员和其他直接责任人员依法给予行政处分。
条件与规范方向核对
-/
def check_411e0661be46_21 : Rule :=
  ⟨"统计调查对象虚报、瞒报、伪造、篡改统计资料或者拒报、屡次迟报统计资料的，由县级以上人民政府统计机构责令改正，并给予通报批评，情节较重", .condition, "", .option, "对负有直接责任的主管人员和其他直接责任人员依法给予行政处分"⟩
theorem rule_411e0661be46_21 (e : Evidence) :
    (review check_411e0661be46_21 e = .missing ∨ review check_411e0661be46_21 e = .prohibited) ↔
    conflict check_411e0661be46_21 e := conflict_iff check_411e0661be46_21 e
example : tests check_411e0661be46_21 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第十三条（节选）　双方通过书面形式、电话沟通、网络协商等其他形式达成一致意见的，应当通过会议纪要、备忘录等书面文件予以确定，经双方协商代表签字、盖章后对双方具有法律约束力。
条件与规范方向核对
-/
def check_505ecf508649_13 : Rule :=
  ⟨"双方通过书面形式、电话沟通、网络协商等其他形式达成一致意见", .condition, "", .duty, "通过会议纪要、备忘录等书面文件予以确定，经双方协商代表签字、盖章后对双方具有法律约束力"⟩
theorem rule_505ecf508649_13 (e : Evidence) :
    (review check_505ecf508649_13 e = .missing ∨ review check_505ecf508649_13 e = .prohibited) ↔
    conflict check_505ecf508649_13 e := conflict_iff check_505ecf508649_13 e
example : tests check_505ecf508649_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第二十一条（节选）　未成年人的父母离异或者长期分居的，应当相互配合做好未成年子女的预防犯罪教育。
条件与规范方向核对
-/
def check_6ebf0ceac28a_21 : Rule :=
  ⟨"未成年人的父母离异或者长期分居", .condition, "", .duty, "相互配合做好未成年子女的预防犯罪教育"⟩
theorem rule_6ebf0ceac28a_21 (e : Evidence) :
    (review check_6ebf0ceac28a_21 e = .missing ∨ review check_6ebf0ceac28a_21 e = .prohibited) ↔
    conflict check_6ebf0ceac28a_21 e := conflict_iff check_6ebf0ceac28a_21 e
example : tests check_6ebf0ceac28a_21 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
