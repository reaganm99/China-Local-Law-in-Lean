import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第五条（节选）　三清山管委会的职责是：（一）宣传、贯彻有关风景名胜区保护和管理的法律、法规；（二）组织实施三清山风景名胜区《总体规划》和《三清山风景名胜区详细规划》（以下简称《详细规划》），保护和合理利用风景名胜资源；
列举前两项归类核对
-/
def check_ecad950d4b36_5 : Rule :=
  ⟨"三清山管委会的职责是", .member, "宣传、贯彻有关风景名胜区保护和管理的法律、法规", "组织实施三清山风景名胜区《总体规划》和《三清山风景名胜区详细规划》（以下简称《详细规划》），保护和合理利用风景名胜资源"⟩
theorem rule_ecad950d4b36_5 (e : Evidence) (i : Position) :
    review check_ecad950d4b36_5 e i = .listed ↔
    e.applies check_ecad950d4b36_5 i (words check_ecad950d4b36_5 i) = .yes ∧
    e.fact check_ecad950d4b36_5 i (words check_ecad950d4b36_5 i) = .yes :=
  positive_iff check_ecad950d4b36_5 e i
example : tests check_ecad950d4b36_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第三十四条（节选）　下列可能涉及专利的重大经济活动，应当进行专利审查：（一）国有及国有控股企业重大技术引进项目、重大合资合作项目的审批；（二）具有重要专利权的国有及国有控股企业并购、重组、转让项目的审批；
列举前两项分别核对
-/
def check_a0df11f840b3_34 : Rule :=
  ⟨"下列可能涉及专利的重大经济活动，应当进行专利审查", .must, "国有及国有控股企业重大技术引进项目、重大合资合作项目的审批", "具有重要专利权的国有及国有控股企业并购、重组、转让项目的审批"⟩
theorem rule_a0df11f840b3_34 (e : Evidence) (i : Position) :
    review check_a0df11f840b3_34 e i = .fulfilled ↔
    e.applies check_a0df11f840b3_34 i (words check_a0df11f840b3_34 i) = .yes ∧
    e.fact check_a0df11f840b3_34 i (words check_a0df11f840b3_34 i) = .yes :=
  positive_iff check_a0df11f840b3_34 e i
example : tests check_a0df11f840b3_34 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第二十三条（节选）　乡镇人民代表大会主席职责是：（一）负责召集、主持乡镇人民代表大会主席团会议，处理乡镇人民代表大会闭会期间的日常工作；（二）宣传、贯彻宪法、法律、行政法规、地方性法规和上级人民代表大会及其常务委员会和乡镇人民代表大会及其主席团的决议、决定；
列举前两项归类核对
-/
def check_7056a9596333_23 : Rule :=
  ⟨"乡镇人民代表大会主席职责是", .member, "负责召集、主持乡镇人民代表大会主席团会议，处理乡镇人民代表大会闭会期间的日常工作", "宣传、贯彻宪法、法律、行政法规、地方性法规和上级人民代表大会及其常务委员会和乡镇人民代表大会及其主席团的决议、决定"⟩
theorem rule_7056a9596333_23 (e : Evidence) (i : Position) :
    review check_7056a9596333_23 e i = .listed ↔
    e.applies check_7056a9596333_23 i (words check_7056a9596333_23 i) = .yes ∧
    e.fact check_7056a9596333_23 i (words check_7056a9596333_23 i) = .yes :=
  positive_iff check_7056a9596333_23 e i
example : tests check_7056a9596333_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第二十六条（节选）　乡镇人民代表大会主席团对乡镇人民代表大会负责并报告工作，其职责是：（一）在本行政区域内，保证宪法、法律、行政法规、地方性法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行；（二）主持乡镇人民代表大会会议，负责筹备和召集下一次人民代表大会会议，并审议代表资格审查委员会对代表资格的审查报告；
列举前两项归类核对
-/
def check_7056a9596333_26 : Rule :=
  ⟨"乡镇人民代表大会主席团对乡镇人民代表大会负责并报告工作，其职责是", .member, "在本行政区域内，保证宪法、法律、行政法规、地方性法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行", "主持乡镇人民代表大会会议，负责筹备和召集下一次人民代表大会会议，并审议代表资格审查委员会对代表资格的审查报告"⟩
theorem rule_7056a9596333_26 (e : Evidence) (i : Position) :
    review check_7056a9596333_26 e i = .listed ↔
    e.applies check_7056a9596333_26 i (words check_7056a9596333_26 i) = .yes ∧
    e.fact check_7056a9596333_26 i (words check_7056a9596333_26 i) = .yes :=
  positive_iff check_7056a9596333_26 e i
example : tests check_7056a9596333_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第四条（节选）　其主要职责是：（一）宣传、贯彻有关风景名胜区保护和管理的法律、法规；（二）参与编制并组织实施井冈山风景名胜区规划；
列举前两项归类核对
-/
def check_764ab554921e_4 : Rule :=
  ⟨"其主要职责是", .member, "宣传、贯彻有关风景名胜区保护和管理的法律、法规", "参与编制并组织实施井冈山风景名胜区规划"⟩
theorem rule_764ab554921e_4 (e : Evidence) (i : Position) :
    review check_764ab554921e_4 e i = .listed ↔
    e.applies check_764ab554921e_4 i (words check_764ab554921e_4 i) = .yes ∧
    e.fact check_764ab554921e_4 i (words check_764ab554921e_4 i) = .yes :=
  positive_iff check_764ab554921e_4 e i
example : tests check_764ab554921e_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文节选
第四条（节选）　其主要职责是：（一）监督检查涉及企业负担的法律、法规以及规章的执行；（二）依法受理和调查违法增加企业负担的投诉、举报，并向本级人民政府提出处理意见；
列举前两项归类核对
-/
def check_9c6fca3bdf23_4 : Rule :=
  ⟨"其主要职责是", .member, "监督检查涉及企业负担的法律、法规以及规章的执行", "依法受理和调查违法增加企业负担的投诉、举报，并向本级人民政府提出处理意见"⟩
theorem rule_9c6fca3bdf23_4 (e : Evidence) (i : Position) :
    review check_9c6fca3bdf23_4 e i = .listed ↔
    e.applies check_9c6fca3bdf23_4 i (words check_9c6fca3bdf23_4 i) = .yes ∧
    e.fact check_9c6fca3bdf23_4 i (words check_9c6fca3bdf23_4 i) = .yes :=
  positive_iff check_9c6fca3bdf23_4 e i
example : tests check_9c6fca3bdf23_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第八条（节选）　传统村落所在地乡（镇）人民政府负责本行政区域内传统村落的日常管理，履行以下职责：（一）配合做好传统村落保护发展规划的编制与实施；（二）制定传统村落保护实施方案，组织实施保护发展项目；
列举前两项归类核对
-/
def check_ec49ceb88006_8 : Rule :=
  ⟨"传统村落所在地乡（镇）人民政府负责本行政区域内传统村落的日常管理，履行以下职责", .member, "配合做好传统村落保护发展规划的编制与实施", "制定传统村落保护实施方案，组织实施保护发展项目"⟩
theorem rule_ec49ceb88006_8 (e : Evidence) (i : Position) :
    review check_ec49ceb88006_8 e i = .listed ↔
    e.applies check_ec49ceb88006_8 i (words check_ec49ceb88006_8 i) = .yes ∧
    e.fact check_ec49ceb88006_8 i (words check_ec49ceb88006_8 i) = .yes :=
  positive_iff check_ec49ceb88006_8 e i
example : tests check_ec49ceb88006_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第十六条（节选）　传统村落保护发展规划具体包括下列内容：（一）保护原则、保护内容和保护范围；（二）核心保护区和建设控制地带的划定；
列举前两项归类核对
-/
def check_ec49ceb88006_16 : Rule :=
  ⟨"传统村落保护发展规划具体包括下列内容", .member, "保护原则、保护内容和保护范围", "核心保护区和建设控制地带的划定"⟩
theorem rule_ec49ceb88006_16 (e : Evidence) (i : Position) :
    review check_ec49ceb88006_16 e i = .listed ↔
    e.applies check_ec49ceb88006_16 i (words check_ec49ceb88006_16 i) = .yes ∧
    e.fact check_ec49ceb88006_16 i (words check_ec49ceb88006_16 i) = .yes :=
  positive_iff check_ec49ceb88006_16 e i
example : tests check_ec49ceb88006_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第七条（节选）　农业农村主管部门在农业机械管理方面的职责是：（一）组织实施有关农业机械的法律、法规和规章；（二）制定并组织实施本行政区域的农业机械化发展规划，指导农业机械服务体系建设，组织开展农业机械社会化服务；
列举前两项归类核对
-/
def check_da1a1e9ed21e_7 : Rule :=
  ⟨"农业农村主管部门在农业机械管理方面的职责是", .member, "组织实施有关农业机械的法律、法规和规章", "制定并组织实施本行政区域的农业机械化发展规划，指导农业机械服务体系建设，组织开展农业机械社会化服务"⟩
theorem rule_da1a1e9ed21e_7 (e : Evidence) (i : Position) :
    review check_da1a1e9ed21e_7 e i = .listed ↔
    e.applies check_da1a1e9ed21e_7 i (words check_da1a1e9ed21e_7 i) = .yes ∧
    e.fact check_da1a1e9ed21e_7 i (words check_da1a1e9ed21e_7 i) = .yes :=
  positive_iff check_da1a1e9ed21e_7 e i
example : tests check_da1a1e9ed21e_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第九条（节选）　乡镇农机管理服务机构的职责是：（一）执行有关农业机械的法律、法规和规章；（二）规划辖区内农业机械服务体系的建设，指导农业机械服务组织开展服务工作，指导签订农业机械作业服务合同并监督执行；
列举前两项归类核对
-/
def check_da1a1e9ed21e_9 : Rule :=
  ⟨"乡镇农机管理服务机构的职责是", .member, "执行有关农业机械的法律、法规和规章", "规划辖区内农业机械服务体系的建设，指导农业机械服务组织开展服务工作，指导签订农业机械作业服务合同并监督执行"⟩
theorem rule_da1a1e9ed21e_9 (e : Evidence) (i : Position) :
    review check_da1a1e9ed21e_9 e i = .listed ↔
    e.applies check_da1a1e9ed21e_9 i (words check_da1a1e9ed21e_9 i) = .yes ∧
    e.fact check_da1a1e9ed21e_9 i (words check_da1a1e9ed21e_9 i) = .yes :=
  positive_iff check_da1a1e9ed21e_9 e i
example : tests check_da1a1e9ed21e_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第三条（节选）　本规定所指的代表建议、批评和意见包括：（一）县级以上地方各级人民代表大会代表在人民代表大会会议期间，书面向本级人民代表大会提出的建议、批评和意见；（二）代表在人民代表大会会议期间提出的议案，人民代表大会主席团决定改作建议、批评和意见的；
列举前两项归类核对
-/
def check_69e05ddb7c53_3 : Rule :=
  ⟨"本规定所指的代表建议、批评和意见包括", .member, "县级以上地方各级人民代表大会代表在人民代表大会会议期间，书面向本级人民代表大会提出的建议、批评和意见", "代表在人民代表大会会议期间提出的议案，人民代表大会主席团决定改作建议、批评和意见的"⟩
theorem rule_69e05ddb7c53_3 (e : Evidence) (i : Position) :
    review check_69e05ddb7c53_3 e i = .listed ↔
    e.applies check_69e05ddb7c53_3 i (words check_69e05ddb7c53_3 i) = .yes ∧
    e.fact check_69e05ddb7c53_3 i (words check_69e05ddb7c53_3 i) = .yes :=
  positive_iff check_69e05ddb7c53_3 e i
example : tests check_69e05ddb7c53_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第十九条（节选）　年度地质灾害防治方案包括下列内容：（一）地质灾害年度趋势预测；（二）地质灾害重点防治区、重点防范期；
列举前两项归类核对
-/
def check_7ae6630cecfb_19 : Rule :=
  ⟨"年度地质灾害防治方案包括下列内容", .member, "地质灾害年度趋势预测", "地质灾害重点防治区、重点防范期"⟩
theorem rule_7ae6630cecfb_19 (e : Evidence) (i : Position) :
    review check_7ae6630cecfb_19 e i = .listed ↔
    e.applies check_7ae6630cecfb_19 i (words check_7ae6630cecfb_19 i) = .yes ∧
    e.fact check_7ae6630cecfb_19 i (words check_7ae6630cecfb_19 i) = .yes :=
  positive_iff check_7ae6630cecfb_19 e i
example : tests check_7ae6630cecfb_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文节选
第四条（节选）　县级以上人民政府语言文字工作委员会负责管理、监督和协调本行政区域内国家通用语言文字的推广、使用，其主要职责是：（一）贯彻实施有关国家通用语言文字的法律、法规、规章和政策；（二）制定并组织实施本行政区域内国家通用语言文字工作规划；
列举前两项归类核对
-/
def check_5347b250296c_4 : Rule :=
  ⟨"县级以上人民政府语言文字工作委员会负责管理、监督和协调本行政区域内国家通用语言文字的推广、使用，其主要职责是", .member, "贯彻实施有关国家通用语言文字的法律、法规、规章和政策", "制定并组织实施本行政区域内国家通用语言文字工作规划"⟩
theorem rule_5347b250296c_4 (e : Evidence) (i : Position) :
    review check_5347b250296c_4 e i = .listed ↔
    e.applies check_5347b250296c_4 i (words check_5347b250296c_4 i) = .yes ∧
    e.fact check_5347b250296c_4 i (words check_5347b250296c_4 i) = .yes :=
  positive_iff check_5347b250296c_4 e i
example : tests check_5347b250296c_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第九条（节选）　关系社会公共利益、公众安全的基础设施项目的范围包括：（一）煤炭、石油、天然气、电力、新能源等能源项目；（二）铁路、公路、城市道路、地铁、管道、桥梁、水运、航空、邮政、综合交通枢纽等交通运输项目；
列举前两项归类核对
-/
def check_db8c38cd5f79_9 : Rule :=
  ⟨"关系社会公共利益、公众安全的基础设施项目的范围包括", .member, "煤炭、石油、天然气、电力、新能源等能源项目", "铁路、公路、城市道路、地铁、管道、桥梁、水运、航空、邮政、综合交通枢纽等交通运输项目"⟩
theorem rule_db8c38cd5f79_9 (e : Evidence) (i : Position) :
    review check_db8c38cd5f79_9 e i = .listed ↔
    e.applies check_db8c38cd5f79_9 i (words check_db8c38cd5f79_9 i) = .yes ∧
    e.fact check_db8c38cd5f79_9 i (words check_db8c38cd5f79_9 i) = .yes :=
  positive_iff check_db8c38cd5f79_9 e i
example : tests check_db8c38cd5f79_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第十条（节选）　关系社会公共利益、公众安全的公用事业项目的范围包括：（一）供水、排水、供电、供气、供热、污水和垃圾处理、公共交通、公共停车场、园林绿化、照明等项目；（二）非经营性科技、教育、文化、卫生、体育、旅游，以及社会福利设施等项目；
列举前两项归类核对
-/
def check_db8c38cd5f79_10 : Rule :=
  ⟨"关系社会公共利益、公众安全的公用事业项目的范围包括", .member, "供水、排水、供电、供气、供热、污水和垃圾处理、公共交通、公共停车场、园林绿化、照明等项目", "非经营性科技、教育、文化、卫生、体育、旅游，以及社会福利设施等项目"⟩
theorem rule_db8c38cd5f79_10 (e : Evidence) (i : Position) :
    review check_db8c38cd5f79_10 e i = .listed ↔
    e.applies check_db8c38cd5f79_10 i (words check_db8c38cd5f79_10 i) = .yes ∧
    e.fact check_db8c38cd5f79_10 i (words check_db8c38cd5f79_10 i) = .yes :=
  positive_iff check_db8c38cd5f79_10 e i
example : tests check_db8c38cd5f79_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第十一条（节选）　使用国有资金投资项目的范围包括：（一）使用各级各类财政性资金的项目；（二）使用国有企业事业单位资金，并且国有资产投资占控股或者主导地位的项目。
列举前两项归类核对
-/
def check_db8c38cd5f79_11 : Rule :=
  ⟨"使用国有资金投资项目的范围包括", .member, "使用各级各类财政性资金的项目", "使用国有企业事业单位资金，并且国有资产投资占控股或者主导地位的项目"⟩
theorem rule_db8c38cd5f79_11 (e : Evidence) (i : Position) :
    review check_db8c38cd5f79_11 e i = .listed ↔
    e.applies check_db8c38cd5f79_11 i (words check_db8c38cd5f79_11 i) = .yes ∧
    e.fact check_db8c38cd5f79_11 i (words check_db8c38cd5f79_11 i) = .yes :=
  positive_iff check_db8c38cd5f79_11 e i
example : tests check_db8c38cd5f79_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第十二条（节选）　国家融资项目是指县级以上人民政府依照法定权限融资的项目，范围包括：（一）使用政府发行债券所筹资金的项目；（二）使用政府对外借款或者担保所筹资金的项目；
列举前两项归类核对
-/
def check_db8c38cd5f79_12 : Rule :=
  ⟨"国家融资项目是指县级以上人民政府依照法定权限融资的项目，范围包括", .member, "使用政府发行债券所筹资金的项目", "使用政府对外借款或者担保所筹资金的项目"⟩
theorem rule_db8c38cd5f79_12 (e : Evidence) (i : Position) :
    review check_db8c38cd5f79_12 e i = .listed ↔
    e.applies check_db8c38cd5f79_12 i (words check_db8c38cd5f79_12 i) = .yes ∧
    e.fact check_db8c38cd5f79_12 i (words check_db8c38cd5f79_12 i) = .yes :=
  positive_iff check_db8c38cd5f79_12 e i
example : tests check_db8c38cd5f79_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第十三条（节选）　使用国际组织或者外国政府资金项目的范围包括：（一）使用世界银行、亚洲开发银行等国际组织贷款资金的项目；（二）使用外国政府及其机构贷款资金的项目；
列举前两项归类核对
-/
def check_db8c38cd5f79_13 : Rule :=
  ⟨"使用国际组织或者外国政府资金项目的范围包括", .member, "使用世界银行、亚洲开发银行等国际组织贷款资金的项目", "使用外国政府及其机构贷款资金的项目"⟩
theorem rule_db8c38cd5f79_13 (e : Evidence) (i : Position) :
    review check_db8c38cd5f79_13 e i = .listed ↔
    e.applies check_db8c38cd5f79_13 i (words check_db8c38cd5f79_13 i) = .yes ∧
    e.fact check_db8c38cd5f79_13 i (words check_db8c38cd5f79_13 i) = .yes :=
  positive_iff check_db8c38cd5f79_13 e i
example : tests check_db8c38cd5f79_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第三十一条（节选）　开标记录应当如实载明下列内容：（一）招标项目的名称、规模等基本情况；（二）开标时间和地点；
列举前两项分别核对
-/
def check_db8c38cd5f79_31 : Rule :=
  ⟨"开标记录应当如实载明下列内容", .must, "招标项目的名称、规模等基本情况", "开标时间和地点"⟩
theorem rule_db8c38cd5f79_31 (e : Evidence) (i : Position) :
    review check_db8c38cd5f79_31 e i = .fulfilled ↔
    e.applies check_db8c38cd5f79_31 i (words check_db8c38cd5f79_31 i) = .yes ∧
    e.fact check_db8c38cd5f79_31 i (words check_db8c38cd5f79_31 i) = .yes :=
  positive_iff check_db8c38cd5f79_31 e i
example : tests check_db8c38cd5f79_31 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第十二条（节选）　审计机关对本级预算收支执行情况进行审计监督，包括下列内容：（一）财政部门按照本级人民代表大会批准的本级预算向本级各部门（含直属单位）批复预算的情况、本级预算执行中调整情况和预算收支变化情况；（二）预算收入征收部门依照法律、法规的规定和国家、省人民政府的其他有关规定征收预算收入情况；
列举前两项归类核对
-/
def check_b27ad4300a79_12 : Rule :=
  ⟨"审计机关对本级预算收支执行情况进行审计监督，包括下列内容", .member, "财政部门按照本级人民代表大会批准的本级预算向本级各部门（含直属单位）批复预算的情况、本级预算执行中调整情况和预算收支变化情况", "预算收入征收部门依照法律、法规的规定和国家、省人民政府的其他有关规定征收预算收入情况"⟩
theorem rule_b27ad4300a79_12 (e : Evidence) (i : Position) :
    review check_b27ad4300a79_12 e i = .listed ↔
    e.applies check_b27ad4300a79_12 i (words check_b27ad4300a79_12 i) = .yes ∧
    e.fact check_b27ad4300a79_12 i (words check_b27ad4300a79_12 i) = .yes :=
  positive_iff check_b27ad4300a79_12 e i
example : tests check_b27ad4300a79_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第十四条（节选）　审计机关对与本级人民政府财政部门直接发生预算缴款、拨款关系的部门、单位的预算执行情况和决算，以及其他财政收支情况进行审计监督，包括下列内容：（一）预算经费收支、结余和专项资金的管理、使用情况；（二）各项行政事业性收费、罚没收入、经营收入和其他收入的真实性、合法性及其管理情况；
列举前两项归类核对
-/
def check_b27ad4300a79_14 : Rule :=
  ⟨"审计机关对与本级人民政府财政部门直接发生预算缴款、拨款关系的部门、单位的预算执行情况和决算，以及其他财政收支情况进行审计监督，包括下列内容", .member, "预算经费收支、结余和专项资金的管理、使用情况", "各项行政事业性收费、罚没收入、经营收入和其他收入的真实性、合法性及其管理情况"⟩
theorem rule_b27ad4300a79_14 (e : Evidence) (i : Position) :
    review check_b27ad4300a79_14 e i = .listed ↔
    e.applies check_b27ad4300a79_14 i (words check_b27ad4300a79_14 i) = .yes ∧
    e.fact check_b27ad4300a79_14 i (words check_b27ad4300a79_14 i) = .yes :=
  positive_iff check_b27ad4300a79_14 e i
example : tests check_b27ad4300a79_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第十五条（节选）　审计机关对下级人民政府的预算执行情况和决算以及其他财政收支情况进行审计监督，包括下列内容：（一）执行国家财政法律、法规和方针政策情况，建立和完善财税制度情况，推进和完善各项财政改革情况，财政体制运行情况；（二）财政预决算编制情况；
列举前两项归类核对
-/
def check_b27ad4300a79_15 : Rule :=
  ⟨"审计机关对下级人民政府的预算执行情况和决算以及其他财政收支情况进行审计监督，包括下列内容", .member, "执行国家财政法律、法规和方针政策情况，建立和完善财税制度情况，推进和完善各项财政改革情况，财政体制运行情况", "财政预决算编制情况"⟩
theorem rule_b27ad4300a79_15 (e : Evidence) (i : Position) :
    review check_b27ad4300a79_15 e i = .listed ↔
    e.applies check_b27ad4300a79_15 i (words check_b27ad4300a79_15 i) = .yes ∧
    e.fact check_b27ad4300a79_15 i (words check_b27ad4300a79_15 i) = .yes :=
  positive_iff check_b27ad4300a79_15 e i
example : tests check_b27ad4300a79_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第十七条（节选）　审计机关对政府投资和以政府投资为主的建设项目的预算执行情况和决算进行审计监督，包括下列内容：（一）履行基本建设程序情况；（二）资金来源、使用和管理情况；
列举前两项归类核对
-/
def check_b27ad4300a79_17 : Rule :=
  ⟨"审计机关对政府投资和以政府投资为主的建设项目的预算执行情况和决算进行审计监督，包括下列内容", .member, "履行基本建设程序情况", "资金来源、使用和管理情况"⟩
theorem rule_b27ad4300a79_17 (e : Evidence) (i : Position) :
    review check_b27ad4300a79_17 e i = .listed ↔
    e.applies check_b27ad4300a79_17 i (words check_b27ad4300a79_17 i) = .yes ∧
    e.fact check_b27ad4300a79_17 i (words check_b27ad4300a79_17 i) = .yes :=
  positive_iff check_b27ad4300a79_17 e i
example : tests check_b27ad4300a79_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第二十一条（节选）　审计机关对政府部门管理的和其他单位受政府委托管理的公众资金进行审计监督，包括下列内容：（一）基金、资金的征收、分配、使用和结余情况；（二）基金、资金管理和使用的绩效情况；
列举前两项归类核对
-/
def check_b27ad4300a79_21 : Rule :=
  ⟨"审计机关对政府部门管理的和其他单位受政府委托管理的公众资金进行审计监督，包括下列内容", .member, "基金、资金的征收、分配、使用和结余情况", "基金、资金管理和使用的绩效情况"⟩
theorem rule_b27ad4300a79_21 (e : Evidence) (i : Position) :
    review check_b27ad4300a79_21 e i = .listed ↔
    e.applies check_b27ad4300a79_21 i (words check_b27ad4300a79_21 i) = .yes ∧
    e.fact check_b27ad4300a79_21 i (words check_b27ad4300a79_21 i) = .yes :=
  positive_iff check_b27ad4300a79_21 e i
example : tests check_b27ad4300a79_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第二十三条（节选）　审计机关对国有、国有资本占控股地位或者主导地位的企业的财务收支情况，依法进行审计监督，包括下列内容：（一）资产、负债、所有者权益情况；（二）收入、成本、费用情况；
列举前两项归类核对
-/
def check_b27ad4300a79_23 : Rule :=
  ⟨"审计机关对国有、国有资本占控股地位或者主导地位的企业的财务收支情况，依法进行审计监督，包括下列内容", .member, "资产、负债、所有者权益情况", "收入、成本、费用情况"⟩
theorem rule_b27ad4300a79_23 (e : Evidence) (i : Position) :
    review check_b27ad4300a79_23 e i = .listed ↔
    e.applies check_b27ad4300a79_23 i (words check_b27ad4300a79_23 i) = .yes ∧
    e.fact check_b27ad4300a79_23 i (words check_b27ad4300a79_23 i) = .yes :=
  positive_iff check_b27ad4300a79_23 e i
example : tests check_b27ad4300a79_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第二十四条（节选）　审计机关对地方国家的事业组织和使用财政资金的其他事业组织的财务收支情况，依法进行审计监督，包括下列内容：（一）预算经费的收支、结余和专项资金的筹集、使用和管理情况；（二）非税收入、生产经营收入等财务收支情况；
列举前两项归类核对
-/
def check_b27ad4300a79_24 : Rule :=
  ⟨"审计机关对地方国家的事业组织和使用财政资金的其他事业组织的财务收支情况，依法进行审计监督，包括下列内容", .member, "预算经费的收支、结余和专项资金的筹集、使用和管理情况", "非税收入、生产经营收入等财务收支情况"⟩
theorem rule_b27ad4300a79_24 (e : Evidence) (i : Position) :
    review check_b27ad4300a79_24 e i = .listed ↔
    e.applies check_b27ad4300a79_24 i (words check_b27ad4300a79_24 i) = .yes ∧
    e.fact check_b27ad4300a79_24 i (words check_b27ad4300a79_24 i) = .yes :=
  positive_iff check_b27ad4300a79_24 e i
example : tests check_b27ad4300a79_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第二十六条（节选）　经本级人民政府批准，审计机关对农村集体经济组织接受、运用财政资金的情况，依法进行审计监督，包括下列内容：（一）项目、物资和资金的申报情况；（二）项目的组织实施和绩效情况；
列举前两项归类核对
-/
def check_b27ad4300a79_26 : Rule :=
  ⟨"经本级人民政府批准，审计机关对农村集体经济组织接受、运用财政资金的情况，依法进行审计监督，包括下列内容", .member, "项目、物资和资金的申报情况", "项目的组织实施和绩效情况"⟩
theorem rule_b27ad4300a79_26 (e : Evidence) (i : Position) :
    review check_b27ad4300a79_26 e i = .listed ↔
    e.applies check_b27ad4300a79_26 i (words check_b27ad4300a79_26 i) = .yes ∧
    e.fact check_b27ad4300a79_26 i (words check_b27ad4300a79_26 i) = .yes :=
  positive_iff check_b27ad4300a79_26 e i
example : tests check_b27ad4300a79_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第二十七条（节选）　经本级人民政府批准，审计机关对取得财政资金的民办企业，以及私立医院、民办学校等民办非企业组织接受、运用财政资金的情况，依法进行审计监督，包括下列内容：（一）申报、管理和使用财政资金的情况；（二）运用财政资金的项目绩效情况；
列举前两项归类核对
-/
def check_b27ad4300a79_27 : Rule :=
  ⟨"经本级人民政府批准，审计机关对取得财政资金的民办企业，以及私立医院、民办学校等民办非企业组织接受、运用财政资金的情况，依法进行审计监督，包括下列内容", .member, "申报、管理和使用财政资金的情况", "运用财政资金的项目绩效情况"⟩
theorem rule_b27ad4300a79_27 (e : Evidence) (i : Position) :
    review check_b27ad4300a79_27 e i = .listed ↔
    e.applies check_b27ad4300a79_27 i (words check_b27ad4300a79_27 i) = .yes ∧
    e.fact check_b27ad4300a79_27 i (words check_b27ad4300a79_27 i) = .yes :=
  positive_iff check_b27ad4300a79_27 e i
example : tests check_b27ad4300a79_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第五条（节选）　家庭教育的主要内容包括：（一）社会主义核心价值观，理想信念；（二）爱国主义、集体主义、社会主义；
列举前两项归类核对
-/
def check_54b4d3be4eb1_5 : Rule :=
  ⟨"家庭教育的主要内容包括", .member, "社会主义核心价值观，理想信念", "爱国主义、集体主义、社会主义"⟩
theorem rule_54b4d3be4eb1_5 (e : Evidence) (i : Position) :
    review check_54b4d3be4eb1_5 e i = .listed ↔
    e.applies check_54b4d3be4eb1_5 i (words check_54b4d3be4eb1_5 i) = .yes ∧
    e.fact check_54b4d3be4eb1_5 i (words check_54b4d3be4eb1_5 i) = .yes :=
  positive_iff check_54b4d3be4eb1_5 e i
example : tests check_54b4d3be4eb1_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第二十一条（节选）　武夷山国家公园的保护对象主要包括：（一）山地森林生态系统及其景观；（二）以黄腹角雉、黑麂、南方铁杉为代表的珍稀、濒危野生动植物及其原生境；
列举前两项归类核对
-/
def check_48e7f3ed55fa_21 : Rule :=
  ⟨"武夷山国家公园的保护对象主要包括", .member, "山地森林生态系统及其景观", "以黄腹角雉、黑麂、南方铁杉为代表的珍稀、濒危野生动植物及其原生境"⟩
theorem rule_48e7f3ed55fa_21 (e : Evidence) (i : Position) :
    review check_48e7f3ed55fa_21 e i = .listed ↔
    e.applies check_48e7f3ed55fa_21 i (words check_48e7f3ed55fa_21 i) = .yes ∧
    e.fact check_48e7f3ed55fa_21 i (words check_48e7f3ed55fa_21 i) = .yes :=
  positive_iff check_48e7f3ed55fa_21 e i
example : tests check_48e7f3ed55fa_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第三十七条（节选）　新建、改建、扩建桥梁竣工验收后，桥梁建设单位应当及时向所在地设区的市人民政府交通运输主管部门提供相关通航安全数据：（一）桥梁名称、位置；（二）通航桥孔、通航净空尺度；
列举前两项分别核对
-/
def check_44737141bb83_37 : Rule :=
  ⟨"新建、改建、扩建桥梁竣工验收后，桥梁建设单位应当及时向所在地设区的市人民政府交通运输主管部门提供相关通航安全数据", .must, "桥梁名称、位置", "通航桥孔、通航净空尺度"⟩
theorem rule_44737141bb83_37 (e : Evidence) (i : Position) :
    review check_44737141bb83_37 e i = .fulfilled ↔
    e.applies check_44737141bb83_37 i (words check_44737141bb83_37 i) = .yes ∧
    e.fact check_44737141bb83_37 i (words check_44737141bb83_37 i) = .yes :=
  positive_iff check_44737141bb83_37 e i
example : tests check_44737141bb83_37 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第八条（节选）　省人民政府劳动保障行政部门负责全省考核鉴定管理工作，其主要职责是：（一）制定本省考核鉴定工作的有关政策和措施；（二）对考核鉴定机构的设立实施许可；
列举前两项归类核对
-/
def check_1ca409835cf5_8 : Rule :=
  ⟨"省人民政府劳动保障行政部门负责全省考核鉴定管理工作，其主要职责是", .member, "制定本省考核鉴定工作的有关政策和措施", "对考核鉴定机构的设立实施许可"⟩
theorem rule_1ca409835cf5_8 (e : Evidence) (i : Position) :
    review check_1ca409835cf5_8 e i = .listed ↔
    e.applies check_1ca409835cf5_8 i (words check_1ca409835cf5_8 i) = .yes ∧
    e.fact check_1ca409835cf5_8 i (words check_1ca409835cf5_8 i) = .yes :=
  positive_iff check_1ca409835cf5_8 e i
example : tests check_1ca409835cf5_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第九条（节选）　设区的市人民政府劳动保障行政部门负责本市考核鉴定管理工作，其主要职责是：（一）对本市考核鉴定初级、中级职业资格的考核鉴定机构的设立实施许可；（二）对本市考核鉴定工作实施监督、检查；
列举前两项归类核对
-/
def check_1ca409835cf5_9 : Rule :=
  ⟨"设区的市人民政府劳动保障行政部门负责本市考核鉴定管理工作，其主要职责是", .member, "对本市考核鉴定初级、中级职业资格的考核鉴定机构的设立实施许可", "对本市考核鉴定工作实施监督、检查"⟩
theorem rule_1ca409835cf5_9 (e : Evidence) (i : Position) :
    review check_1ca409835cf5_9 e i = .listed ↔
    e.applies check_1ca409835cf5_9 i (words check_1ca409835cf5_9 i) = .yes ∧
    e.fact check_1ca409835cf5_9 i (words check_1ca409835cf5_9 i) = .yes :=
  positive_iff check_1ca409835cf5_9 e i
example : tests check_1ca409835cf5_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第十条（节选）　县（市、区）人民政府劳动保障行政部门负责本县（市、区）的考核鉴定管理工作，其主要职责是：（一）对本县（市、区）的考核鉴定工作实施监督、检查；（二）监督管理本县（市、区）的考核鉴定考评人员和质量督导员；
列举前两项归类核对
-/
def check_1ca409835cf5_10 : Rule :=
  ⟨"县（市、区）人民政府劳动保障行政部门负责本县（市、区）的考核鉴定管理工作，其主要职责是", .member, "对本县（市、区）的考核鉴定工作实施监督、检查", "监督管理本县（市、区）的考核鉴定考评人员和质量督导员"⟩
theorem rule_1ca409835cf5_10 (e : Evidence) (i : Position) :
    review check_1ca409835cf5_10 e i = .listed ↔
    e.applies check_1ca409835cf5_10 i (words check_1ca409835cf5_10 i) = .yes ∧
    e.fact check_1ca409835cf5_10 i (words check_1ca409835cf5_10 i) = .yes :=
  positive_iff check_1ca409835cf5_10 e i
example : tests check_1ca409835cf5_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文节选
第六条（节选）　行政执法监督主要包括下列内容：（一）行政执法主体、人员资格的合法性；（二）行政执法程序的合法性；
列举前两项归类核对
-/
def check_a6f93a69e05a_6 : Rule :=
  ⟨"行政执法监督主要包括下列内容", .member, "行政执法主体、人员资格的合法性", "行政执法程序的合法性"⟩
theorem rule_a6f93a69e05a_6 (e : Evidence) (i : Position) :
    review check_a6f93a69e05a_6 e i = .listed ↔
    e.applies check_a6f93a69e05a_6 i (words check_a6f93a69e05a_6 i) = .yes ∧
    e.fact check_a6f93a69e05a_6 i (words check_a6f93a69e05a_6 i) = .yes :=
  positive_iff check_a6f93a69e05a_6 e i
example : tests check_a6f93a69e05a_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第三条（节选）　各级市场监督管理部门在计量监督管理工作中的具体职责是：（一）贯彻执行计量监督管理的法律、法规；（二）制定计量事业发展规划，推行国家法定计量单位，建立社会公用计量标准，组织量值传递；
列举前两项归类核对
-/
def check_43fb2cfbb66b_3 : Rule :=
  ⟨"各级市场监督管理部门在计量监督管理工作中的具体职责是", .member, "贯彻执行计量监督管理的法律、法规", "制定计量事业发展规划，推行国家法定计量单位，建立社会公用计量标准，组织量值传递"⟩
theorem rule_43fb2cfbb66b_3 (e : Evidence) (i : Position) :
    review check_43fb2cfbb66b_3 e i = .listed ↔
    e.applies check_43fb2cfbb66b_3 i (words check_43fb2cfbb66b_3 i) = .yes ∧
    e.fact check_43fb2cfbb66b_3 i (words check_43fb2cfbb66b_3 i) = .yes :=
  positive_iff check_43fb2cfbb66b_3 e i
example : tests check_43fb2cfbb66b_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第九条（节选）　县级以上人民政府应当依法加强对下列工作的监督检查：（一）防震减灾规划的编制与实施；（二）地震应急预案的编制与实施；
列举前两项分别核对
-/
def check_ee0c0e3e8790_9 : Rule :=
  ⟨"县级以上人民政府应当依法加强对下列工作的监督检查", .must, "防震减灾规划的编制与实施", "地震应急预案的编制与实施"⟩
theorem rule_ee0c0e3e8790_9 (e : Evidence) (i : Position) :
    review check_ee0c0e3e8790_9 e i = .fulfilled ↔
    e.applies check_ee0c0e3e8790_9 i (words check_ee0c0e3e8790_9 i) = .yes ∧
    e.fact check_ee0c0e3e8790_9 i (words check_ee0c0e3e8790_9 i) = .yes :=
  positive_iff check_ee0c0e3e8790_9 e i
example : tests check_ee0c0e3e8790_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文节选
第十七条（节选）　集体合同一般包括以下内容：（一）劳动报酬；（二）工作时间、休息休假；
列举前两项归类核对
-/
def check_a9f5c93d8fb4_17 : Rule :=
  ⟨"集体合同一般包括以下内容", .member, "劳动报酬", "工作时间、休息休假"⟩
theorem rule_a9f5c93d8fb4_17 (e : Evidence) (i : Position) :
    review check_a9f5c93d8fb4_17 e i = .listed ↔
    e.applies check_a9f5c93d8fb4_17 i (words check_a9f5c93d8fb4_17 i) = .yes ∧
    e.fact check_a9f5c93d8fb4_17 i (words check_a9f5c93d8fb4_17 i) = .yes :=
  positive_iff check_a9f5c93d8fb4_17 e i
example : tests check_a9f5c93d8fb4_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第四条（节选）　龙虎山管委会和龟峰管委会的主要职责是：（一）宣传、贯彻有关风景名胜区保护和管理的法律、法规和规章；（二）参与制定并组织实施风景名胜区规划；
列举前两项归类核对
-/
def check_f49e4e0b1b01_4 : Rule :=
  ⟨"龙虎山管委会和龟峰管委会的主要职责是", .member, "宣传、贯彻有关风景名胜区保护和管理的法律、法规和规章", "参与制定并组织实施风景名胜区规划"⟩
theorem rule_f49e4e0b1b01_4 (e : Evidence) (i : Position) :
    review check_f49e4e0b1b01_4 e i = .listed ↔
    e.applies check_f49e4e0b1b01_4 i (words check_f49e4e0b1b01_4 i) = .yes ∧
    e.fact check_f49e4e0b1b01_4 i (words check_f49e4e0b1b01_4 i) = .yes :=
  positive_iff check_f49e4e0b1b01_4 e i
example : tests check_f49e4e0b1b01_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
