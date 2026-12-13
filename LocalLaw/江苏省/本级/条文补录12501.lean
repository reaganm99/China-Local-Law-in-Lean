import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第三十三条（节选）　乡镇人民代表大会主席、副主席的乡镇人民代表大会代表职务被罢免的，其主席、副主席的职务相应撤销；乡镇人民代表大会主席、副主席辞去代表职务的请求被接受或者因为其他情形被终止代表资格的，其主席、副主席的职务相应终止。
两处明示条件及对应事项核对
-/
def check_b2708d2804de_33 : Rule :=
  ⟨"乡镇人民代表大会主席、副主席的乡镇人民代表大会代表职务被罢免的", "其主席、副主席的职务相应撤销", "乡镇人民代表大会主席、副主席辞去代表职务的请求被接受或者因为其他情形被终止代表资格的", "其主席、副主席的职务相应终止", .independent⟩
theorem rule_b2708d2804de_33 (e : Evidence) :
    ((review check_b2708d2804de_33 e).1 = .refer check_b2708d2804de_33.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b2708d2804de_33.first = .yes) ∧
    ((review check_b2708d2804de_33 e).2 = .refer check_b2708d2804de_33.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b2708d2804de_33.second = .yes ∧ additional check_b2708d2804de_33 e = .yes) :=
  review_iff check_b2708d2804de_33 e
set_option maxRecDepth 4096 in
example : tests check_b2708d2804de_33 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第六十九条（节选）　已经常务委员会批准的地方性法规，同宪法、法律、行政法规和本省的地方性法规相抵触或者不适当的，由主任会议建议制定机关予以修改或者废止；制定机关不予修改或者废止的，由常务委员会提请省人民代表大会审议决定予以修改或者撤销。
两处明示条件及对应事项核对
-/
def check_b6c8d2f959a6_69 : Rule :=
  ⟨"已经常务委员会批准的地方性法规，同宪法、法律、行政法规和本省的地方性法规相抵触或者不适当的", "由主任会议建议制定机关予以修改或者废止", "制定机关不予修改或者废止的", "由常务委员会提请省人民代表大会审议决定予以修改或者撤销", .independent⟩
theorem rule_b6c8d2f959a6_69 (e : Evidence) :
    ((review check_b6c8d2f959a6_69 e).1 = .refer check_b6c8d2f959a6_69.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b6c8d2f959a6_69.first = .yes) ∧
    ((review check_b6c8d2f959a6_69 e).2 = .refer check_b6c8d2f959a6_69.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b6c8d2f959a6_69.second = .yes ∧ additional check_b6c8d2f959a6_69 e = .yes) :=
  review_iff check_b6c8d2f959a6_69 e
set_option maxRecDepth 4096 in
example : tests check_b6c8d2f959a6_69 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文节选
第三十五条（节选）　规划范围为经济技术开发区、高新技术产业开发区等经济社会发展功能区的规划，以本功能区内特定领域为对象的，参照适用本条例对专项规划的有关规定；以本功能区国民经济和社会发展为对象的，参照适用本条例对区域规划的有关规定。
两处明示条件及对应事项核对
-/
def check_e55bd150b552_35 : Rule :=
  ⟨"规划范围为经济技术开发区、高新技术产业开发区等经济社会发展功能区的规划，以本功能区内特定领域为对象的", "参照适用本条例对专项规划的有关规定", "以本功能区国民经济和社会发展为对象的", "参照适用本条例对区域规划的有关规定", .independent⟩
theorem rule_e55bd150b552_35 (e : Evidence) :
    ((review check_e55bd150b552_35 e).1 = .refer check_e55bd150b552_35.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e55bd150b552_35.first = .yes) ∧
    ((review check_e55bd150b552_35 e).2 = .refer check_e55bd150b552_35.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e55bd150b552_35.second = .yes ∧ additional check_e55bd150b552_35 e = .yes) :=
  review_iff check_e55bd150b552_35 e
set_option maxRecDepth 4096 in
example : tests check_e55bd150b552_35 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第三十七条（节选）　规范性文件存在本条例第二十八条所列情形，经沟通协调，制定机关或者其有关办事机构、工作部门同意进行修改或者废止，并提出书面处理计划和时限的，审查中止；制定机关修改、废止相关规范性文件的，审查终止。
两处明示条件及对应事项核对
-/
def check_9e5d8d8cfb92_37 : Rule :=
  ⟨"规范性文件存在本条例第二十八条所列情形，经沟通协调，制定机关或者其有关办事机构、工作部门同意进行修改或者废止，并提出书面处理计划和时限的", "审查中止", "制定机关修改、废止相关规范性文件的", "审查终止", .independent⟩
theorem rule_9e5d8d8cfb92_37 (e : Evidence) :
    ((review check_9e5d8d8cfb92_37 e).1 = .refer check_9e5d8d8cfb92_37.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9e5d8d8cfb92_37.first = .yes) ∧
    ((review check_9e5d8d8cfb92_37 e).2 = .refer check_9e5d8d8cfb92_37.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9e5d8d8cfb92_37.second = .yes ∧ additional check_9e5d8d8cfb92_37 e = .yes) :=
  review_iff check_9e5d8d8cfb92_37 e
set_option maxRecDepth 4096 in
example : tests check_9e5d8d8cfb92_37 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第四十九条（节选）　依照有关法律规定，县级以上的地方各级人民代表大会代表资格终止的，由代表资格审查委员会按程序报本级人民代表大会常务委员会，由本级人民代表大会常务委员会予以公告；乡级人民代表大会代表资格终止的，由代表资格审查委员会报本级人民代表大会，由本级人民代表大会予以公告。
两处明示条件及对应事项核对
-/
def check_082aca1a2496_49 : Rule :=
  ⟨"依照有关法律规定，县级以上的地方各级人民代表大会代表资格终止的", "由代表资格审查委员会按程序报本级人民代表大会常务委员会，由本级人民代表大会常务委员会予以公告", "乡级人民代表大会代表资格终止的", "由代表资格审查委员会报本级人民代表大会，由本级人民代表大会予以公告", .independent⟩
theorem rule_082aca1a2496_49 (e : Evidence) :
    ((review check_082aca1a2496_49 e).1 = .refer check_082aca1a2496_49.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_082aca1a2496_49.first = .yes) ∧
    ((review check_082aca1a2496_49 e).2 = .refer check_082aca1a2496_49.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_082aca1a2496_49.second = .yes ∧ additional check_082aca1a2496_49 e = .yes) :=
  review_iff check_082aca1a2496_49 e
set_option maxRecDepth 4096 in
example : tests check_082aca1a2496_49 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第三十八条（节选）　违反《工会法》和本办法规定，侵犯工会及其工作人员合法权益的，地方总工会有权责令其限期改正；拒不改正的，由工会提请人民政府或者有关部门予以处理，或者由工会、工会工作人员向人民法院提起诉讼。
后续条件和初始情形分开核对
-/
def check_7c677d2a6b44_38 : Rule :=
  ⟨"违反《工会法》和本办法规定，侵犯工会及其工作人员合法权益的", "地方总工会有权责令其限期改正", "拒不改正的", "由工会提请人民政府或者有关部门予以处理，或者由工会、工会工作人员向人民法院提起诉讼", .later⟩
theorem rule_7c677d2a6b44_38 (e : Evidence) :
    ((review check_7c677d2a6b44_38 e).1 = .refer check_7c677d2a6b44_38.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7c677d2a6b44_38.first = .yes) ∧
    ((review check_7c677d2a6b44_38 e).2 = .refer check_7c677d2a6b44_38.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7c677d2a6b44_38.second = .yes ∧ additional check_7c677d2a6b44_38 e = .yes) :=
  review_iff check_7c677d2a6b44_38 e
set_option maxRecDepth 4096 in
example : tests check_7c677d2a6b44_38 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文节选
第二十三条（节选）　不如实提供情况和有关资料或者拒绝、干扰依法检查的，给予警告，责令改正；拒不改正的，责令停业整顿。
后续条件和初始情形分开核对
-/
def check_afb0a8326d07_23 : Rule :=
  ⟨"不如实提供情况和有关资料或者拒绝、干扰依法检查的", "给予警告，责令改正", "拒不改正的", "责令停业整顿", .later⟩
theorem rule_afb0a8326d07_23 (e : Evidence) :
    ((review check_afb0a8326d07_23 e).1 = .refer check_afb0a8326d07_23.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_afb0a8326d07_23.first = .yes) ∧
    ((review check_afb0a8326d07_23 e).2 = .refer check_afb0a8326d07_23.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_afb0a8326d07_23.second = .yes ∧ additional check_afb0a8326d07_23 e = .yes) :=
  review_iff check_afb0a8326d07_23 e
set_option maxRecDepth 4096 in
example : tests check_afb0a8326d07_23 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第七十九条（节选）　政府采购工程以及与工程建设有关的货物、服务，采用招标方式的，适用招标投标法律、法规和本条例的规定；政府采购与工程建设无关的货物、服务，采用招标方式的，适用政府采购法律、法规的规定。
两处明示条件及对应事项核对
-/
def check_1f012bf1d8d5_79 : Rule :=
  ⟨"政府采购工程以及与工程建设有关的货物、服务，采用招标方式的", "适用招标投标法律、法规和本条例的规定", "政府采购与工程建设无关的货物、服务，采用招标方式的", "适用政府采购法律、法规的规定", .independent⟩
theorem rule_1f012bf1d8d5_79 (e : Evidence) :
    ((review check_1f012bf1d8d5_79 e).1 = .refer check_1f012bf1d8d5_79.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1f012bf1d8d5_79.first = .yes) ∧
    ((review check_1f012bf1d8d5_79 e).2 = .refer check_1f012bf1d8d5_79.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1f012bf1d8d5_79.second = .yes ∧ additional check_1f012bf1d8d5_79 e = .yes) :=
  review_iff check_1f012bf1d8d5_79 e
set_option maxRecDepth 4096 in
example : tests check_1f012bf1d8d5_79 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第五十四条（节选）　违反本条例第三十三条规定，不提交有关资料，或者违反第三十九条第一款规定，不报送有关信息、数据的，由交通运输主管部门责令限期提交、报送；逾期不提交、报送的，给予警告。
后续条件和初始情形分开核对
-/
def check_1fe930c4113d_54 : Rule :=
  ⟨"违反本条例第三十三条规定，不提交有关资料，或者违反第三十九条第一款规定，不报送有关信息、数据的", "由交通运输主管部门责令限期提交、报送", "逾期不提交、报送的", "给予警告", .later⟩
theorem rule_1fe930c4113d_54 (e : Evidence) :
    ((review check_1fe930c4113d_54 e).1 = .refer check_1fe930c4113d_54.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1fe930c4113d_54.first = .yes) ∧
    ((review check_1fe930c4113d_54 e).2 = .refer check_1fe930c4113d_54.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1fe930c4113d_54.second = .yes ∧ additional check_1fe930c4113d_54 e = .yes) :=
  review_iff check_1fe930c4113d_54 e
set_option maxRecDepth 4096 in
example : tests check_1fe930c4113d_54 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文节选
第三十一条（节选）　违反本条例规定，机动车维修经营者的维修作业场所、技术人员、设备设施不符合开业条件的，责令改正；情节严重的，责令停业整顿。
程度条件与前段情形分开核对
-/
def check_dfc0bd9a91ff_31 : Rule :=
  ⟨"违反本条例规定，机动车维修经营者的维修作业场所、技术人员、设备设施不符合开业条件的", "责令改正", "情节严重的", "责令停业整顿", .degree⟩
theorem rule_dfc0bd9a91ff_31 (e : Evidence) :
    ((review check_dfc0bd9a91ff_31 e).1 = .refer check_dfc0bd9a91ff_31.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_dfc0bd9a91ff_31.first = .yes) ∧
    ((review check_dfc0bd9a91ff_31 e).2 = .refer check_dfc0bd9a91ff_31.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_dfc0bd9a91ff_31.second = .yes ∧ additional check_dfc0bd9a91ff_31 e = .yes) :=
  review_iff check_dfc0bd9a91ff_31 e
set_option maxRecDepth 4096 in
example : tests check_dfc0bd9a91ff_31 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第四十六条（节选）　违反本条例第三十条第二款规定，对深井未采取封填措施的，责令限期封填；逾期不封填的，由水行政主管部门代为封填，封填费用由深井所属单位承担。
后续条件和初始情形分开核对
-/
def check_2ec49ccdef84_46 : Rule :=
  ⟨"违反本条例第三十条第二款规定，对深井未采取封填措施的", "责令限期封填", "逾期不封填的", "由水行政主管部门代为封填，封填费用由深井所属单位承担", .later⟩
theorem rule_2ec49ccdef84_46 (e : Evidence) :
    ((review check_2ec49ccdef84_46 e).1 = .refer check_2ec49ccdef84_46.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2ec49ccdef84_46.first = .yes) ∧
    ((review check_2ec49ccdef84_46 e).2 = .refer check_2ec49ccdef84_46.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2ec49ccdef84_46.second = .yes ∧ additional check_2ec49ccdef84_46 e = .yes) :=
  review_iff check_2ec49ccdef84_46 e
set_option maxRecDepth 4096 in
example : tests check_2ec49ccdef84_46 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第五十八条（节选）　邮寄送达的，以回执上注明的收件日期为送达日期；委托、转交送达的，受送达人的签收日期为送达日期。
两处明示条件及对应事项核对
-/
def check_9058c6e11002_58 : Rule :=
  ⟨"邮寄送达的", "以回执上注明的收件日期为送达日期", "委托、转交送达的", "受送达人的签收日期为送达日期", .independent⟩
theorem rule_9058c6e11002_58 (e : Evidence) :
    ((review check_9058c6e11002_58 e).1 = .refer check_9058c6e11002_58.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9058c6e11002_58.first = .yes) ∧
    ((review check_9058c6e11002_58 e).2 = .refer check_9058c6e11002_58.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9058c6e11002_58.second = .yes ∧ additional check_9058c6e11002_58 e = .yes) :=
  review_iff check_9058c6e11002_58 e
set_option maxRecDepth 4096 in
example : tests check_9058c6e11002_58 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百五十三条（节选）　投诉举报已经处理完毕，投诉举报人对处理意见有争议并能够提供新的事实和证据材料的，按照投诉举报流程重新予以处理；投诉举报人不能提供新的事实和证据材料重复投诉举报的，不再处理。
两处明示条件及对应事项核对
-/
def check_9058c6e11002_153 : Rule :=
  ⟨"投诉举报已经处理完毕，投诉举报人对处理意见有争议并能够提供新的事实和证据材料的", "按照投诉举报流程重新予以处理", "投诉举报人不能提供新的事实和证据材料重复投诉举报的", "不再处理", .independent⟩
theorem rule_9058c6e11002_153 (e : Evidence) :
    ((review check_9058c6e11002_153 e).1 = .refer check_9058c6e11002_153.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9058c6e11002_153.first = .yes) ∧
    ((review check_9058c6e11002_153 e).2 = .refer check_9058c6e11002_153.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9058c6e11002_153.second = .yes ∧ additional check_9058c6e11002_153 e = .yes) :=
  review_iff check_9058c6e11002_153 e
set_option maxRecDepth 4096 in
example : tests check_9058c6e11002_153 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第三十五条（节选）　软件产品和信息技术服务影响或者可能影响国家安全的，依法进行国家安全审查；涉及知识产权对外转让的，依法进行知识产权对外转让审查。
两处明示条件及对应事项核对
-/
def check_07f71b14e6f5_35 : Rule :=
  ⟨"软件产品和信息技术服务影响或者可能影响国家安全的", "依法进行国家安全审查", "涉及知识产权对外转让的", "依法进行知识产权对外转让审查", .independent⟩
theorem rule_07f71b14e6f5_35 (e : Evidence) :
    ((review check_07f71b14e6f5_35 e).1 = .refer check_07f71b14e6f5_35.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_07f71b14e6f5_35.first = .yes) ∧
    ((review check_07f71b14e6f5_35 e).2 = .refer check_07f71b14e6f5_35.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_07f71b14e6f5_35.second = .yes ∧ additional check_07f71b14e6f5_35 e = .yes) :=
  review_iff check_07f71b14e6f5_35 e
set_option maxRecDepth 4096 in
example : tests check_07f71b14e6f5_35 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
