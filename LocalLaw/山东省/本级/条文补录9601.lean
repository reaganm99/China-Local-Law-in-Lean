import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第四十九条（节选）　自贸试验区应当持续优化市场环境、政务环境、法治环境、社会环境，构建市场化、法治化、国际化营商环境。
核对同一事项的多项行动记录
-/
def check_4568229a5cfb_49 : Rule :=
  ⟨"自贸试验区应当", ["持续优化市场环境、政务环境、法治环境、社会环境", "构建市场化、法治化、国际化营商环境"]⟩
theorem rule_4568229a5cfb_49 (e : Evidence) :
    (review check_4568229a5cfb_49 e = .supported ↔
      check_4568229a5cfb_49.actions ≠ [] ∧ e.scope check_4568229a5cfb_49.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4568229a5cfb_49.actions, e.action s = .yes) ∧
    (review check_4568229a5cfb_49 e = .gap ↔
      check_4568229a5cfb_49.actions ≠ [] ∧ e.scope check_4568229a5cfb_49.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4568229a5cfb_49.actions, e.action s = .no) :=
  outcomes check_4568229a5cfb_49 e
example : tests check_4568229a5cfb_49 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第十条（节选）　人才培养与开发应当突出经济社会发展需求导向，坚持德才兼备，遵循人才成长规律，注重培养人才创新意识和能力。
核对同一事项的多项行动记录
-/
def check_1322f8e03c76_10 : Rule :=
  ⟨"人才培养与开发应当", ["突出经济社会发展需求导向", "坚持德才兼备", "遵循人才成长规律", "注重培养人才创新意识和能力"]⟩
theorem rule_1322f8e03c76_10 (e : Evidence) :
    (review check_1322f8e03c76_10 e = .supported ↔
      check_1322f8e03c76_10.actions ≠ [] ∧ e.scope check_1322f8e03c76_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1322f8e03c76_10.actions, e.action s = .yes) ∧
    (review check_1322f8e03c76_10 e = .gap ↔
      check_1322f8e03c76_10.actions ≠ [] ∧ e.scope check_1322f8e03c76_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1322f8e03c76_10.actions, e.action s = .no) :=
  outcomes check_1322f8e03c76_10 e
example : tests check_1322f8e03c76_10 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山东省南四湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a546a72250f
原文节选
第三条（节选）　南四湖流域生态保护和高质量发展应当坚持生态优先、绿色发展，遵循政府主导、社会参与、统筹规划、科学利用的原则。
核对同一事项的多项行动记录
-/
def check_00050e7e710a_3 : Rule :=
  ⟨"南四湖流域生态保护和高质量发展应当", ["坚持生态优先、绿色发展", "遵循政府主导、社会参与、统筹规划、科学利用的原则"]⟩
theorem rule_00050e7e710a_3 (e : Evidence) :
    (review check_00050e7e710a_3 e = .supported ↔
      check_00050e7e710a_3.actions ≠ [] ∧ e.scope check_00050e7e710a_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_00050e7e710a_3.actions, e.action s = .yes) ∧
    (review check_00050e7e710a_3 e = .gap ↔
      check_00050e7e710a_3.actions ≠ [] ∧ e.scope check_00050e7e710a_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_00050e7e710a_3.actions, e.action s = .no) :=
  outcomes check_00050e7e710a_3 e
example : tests check_00050e7e710a_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第三条（节选）　土壤污染防治应当坚持风险管控，保障农产品质量安全、人居环境安全，推动土壤资源永续利用。
核对同一事项的多项行动记录
-/
def check_3bab600ae07f_3 : Rule :=
  ⟨"土壤污染防治应当", ["坚持风险管控", "保障农产品质量安全、人居环境安全", "推动土壤资源永续利用"]⟩
theorem rule_3bab600ae07f_3 (e : Evidence) :
    (review check_3bab600ae07f_3 e = .supported ↔
      check_3bab600ae07f_3.actions ≠ [] ∧ e.scope check_3bab600ae07f_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3bab600ae07f_3.actions, e.action s = .yes) ∧
    (review check_3bab600ae07f_3 e = .gap ↔
      check_3bab600ae07f_3.actions ≠ [] ∧ e.scope check_3bab600ae07f_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3bab600ae07f_3.actions, e.action s = .no) :=
  outcomes check_3bab600ae07f_3 e
example : tests check_3bab600ae07f_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第三条（节选）　发展学前教育，必须坚持公益普惠基本方向，实行政府主导、社会参与、公办民办并举的办学体制，大力发展公办幼儿园，扶持普惠性民办幼儿园，鼓励社会力量以多种形式举办幼儿园等学前教育机构。
核对同一事项的多项行动记录
-/
def check_1aa457435d95_3 : Rule :=
  ⟨"发展学前教育，必须", ["坚持公益普惠基本方向", "实行政府主导、社会参与、公办民办并举的办学体制", "大力发展公办幼儿园", "扶持普惠性民办幼儿园", "鼓励社会力量以多种形式举办幼儿园等学前教育机构"]⟩
theorem rule_1aa457435d95_3 (e : Evidence) :
    (review check_1aa457435d95_3 e = .supported ↔
      check_1aa457435d95_3.actions ≠ [] ∧ e.scope check_1aa457435d95_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1aa457435d95_3.actions, e.action s = .yes) ∧
    (review check_1aa457435d95_3 e = .gap ↔
      check_1aa457435d95_3.actions ≠ [] ∧ e.scope check_1aa457435d95_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1aa457435d95_3.actions, e.action s = .no) :=
  outcomes check_1aa457435d95_3 e
example : tests check_1aa457435d95_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第十六条（节选）　宗教院校应当坚持正确的办学方向，建立健全内部管理和运行机制，完善课程设置，改善办学条件，提高办学质量，接受省宗教事务部门和相关部门的指导、监督和检查。
核对同一事项的多项行动记录
-/
def check_7c497a7af6eb_16 : Rule :=
  ⟨"宗教院校应当", ["坚持正确的办学方向", "建立健全内部管理和运行机制", "完善课程设置", "改善办学条件", "提高办学质量", "接受省宗教事务部门和相关部门的指导、监督和检查"]⟩
theorem rule_7c497a7af6eb_16 (e : Evidence) :
    (review check_7c497a7af6eb_16 e = .supported ↔
      check_7c497a7af6eb_16.actions ≠ [] ∧ e.scope check_7c497a7af6eb_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7c497a7af6eb_16.actions, e.action s = .yes) ∧
    (review check_7c497a7af6eb_16 e = .gap ↔
      check_7c497a7af6eb_16.actions ≠ [] ∧ e.scope check_7c497a7af6eb_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7c497a7af6eb_16.actions, e.action s = .no) :=
  outcomes check_7c497a7af6eb_16 e
example : tests check_7c497a7af6eb_16 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第三条（节选）　煤炭开发应当坚持可持续发展战略，实行统一规划、合理布局、综合利用的方针，坚持开发利用与环境保护并重的原则。
核对同一事项的多项行动记录
-/
def check_f44f060c38a5_3 : Rule :=
  ⟨"煤炭开发应当", ["坚持可持续发展战略", "实行统一规划、合理布局、综合利用的方针", "坚持开发利用与环境保护并重的原则"]⟩
theorem rule_f44f060c38a5_3 (e : Evidence) :
    (review check_f44f060c38a5_3 e = .supported ↔
      check_f44f060c38a5_3.actions ≠ [] ∧ e.scope check_f44f060c38a5_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f44f060c38a5_3.actions, e.action s = .yes) ∧
    (review check_f44f060c38a5_3 e = .gap ↔
      check_f44f060c38a5_3.actions ≠ [] ∧ e.scope check_f44f060c38a5_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f44f060c38a5_3.actions, e.action s = .no) :=
  outcomes check_f44f060c38a5_3 e
example : tests check_f44f060c38a5_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第三条（节选）　从事矿产资源开采活动必须坚持安全第一、预防为主的方针，正确处理安全与生产、安全与效益的关系。
核对同一事项的多项行动记录
-/
def check_79f283f17670_3 : Rule :=
  ⟨"从事矿产资源开采活动必须", ["坚持安全第一、预防为主的方针", "正确处理安全与生产、安全与效益的关系"]⟩
theorem rule_79f283f17670_3 (e : Evidence) :
    (review check_79f283f17670_3 e = .supported ↔
      check_79f283f17670_3.actions ≠ [] ∧ e.scope check_79f283f17670_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_79f283f17670_3.actions, e.action s = .yes) ∧
    (review check_79f283f17670_3 e = .gap ↔
      check_79f283f17670_3.actions ≠ [] ∧ e.scope check_79f283f17670_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_79f283f17670_3.actions, e.action s = .no) :=
  outcomes check_79f283f17670_3 e
example : tests check_79f283f17670_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第二十七条（节选）　从事租赁非机动车业务的单位应当提供符合国家安全技术标准的车辆，配备专门管理人员，加强车辆检测、维护和停放秩序管理。
核对同一事项的多项行动记录
-/
def check_f8d99323e4e3_27 : Rule :=
  ⟨"从事租赁非机动车业务的单位应当", ["提供符合国家安全技术标准的车辆", "配备专门管理人员", "加强车辆检测、维护和停放秩序管理"]⟩
theorem rule_f8d99323e4e3_27 (e : Evidence) :
    (review check_f8d99323e4e3_27 e = .supported ↔
      check_f8d99323e4e3_27.actions ≠ [] ∧ e.scope check_f8d99323e4e3_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f8d99323e4e3_27.actions, e.action s = .yes) ∧
    (review check_f8d99323e4e3_27 e = .gap ↔
      check_f8d99323e4e3_27.actions ≠ [] ∧ e.scope check_f8d99323e4e3_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f8d99323e4e3_27.actions, e.action s = .no) :=
  outcomes check_f8d99323e4e3_27 e
example : tests check_f8d99323e4e3_27 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第三条（节选）　家庭教育工作应当坚持中国共产党的领导，全面贯彻党的教育方针。
核对同一事项的多项行动记录
-/
def check_472da91e071c_3 : Rule :=
  ⟨"家庭教育工作应当", ["坚持中国共产党的领导", "全面贯彻党的教育方针"]⟩
theorem rule_472da91e071c_3 (e : Evidence) :
    (review check_472da91e071c_3 e = .supported ↔
      check_472da91e071c_3.actions ≠ [] ∧ e.scope check_472da91e071c_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_472da91e071c_3.actions, e.action s = .yes) ∧
    (review check_472da91e071c_3 e = .gap ↔
      check_472da91e071c_3.actions ≠ [] ∧ e.scope check_472da91e071c_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_472da91e071c_3.actions, e.action s = .no) :=
  outcomes check_472da91e071c_3 e
example : tests check_472da91e071c_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第九条（节选）　人民法院、人民检察院应当发挥职能作用，配合同级人民政府及其有关部门建立家庭教育工作联动机制，建立健全以案释法工作制度，加强青少年法治宣传教育基地建设，及时研究解决涉未成年人案件中的家庭教育指导问题，共同做好家庭教育工作。
核对同一事项的多项行动记录
-/
def check_472da91e071c_9 : Rule :=
  ⟨"人民法院、人民检察院应当", ["发挥职能作用", "配合同级人民政府及其有关部门建立家庭教育工作联动机制", "建立健全以案释法工作制度", "加强青少年法治宣传教育基地建设", "及时研究解决涉未成年人案件中的家庭教育指导问题", "共同做好家庭教育工作"]⟩
theorem rule_472da91e071c_9 (e : Evidence) :
    (review check_472da91e071c_9 e = .supported ↔
      check_472da91e071c_9.actions ≠ [] ∧ e.scope check_472da91e071c_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_472da91e071c_9.actions, e.action s = .yes) ∧
    (review check_472da91e071c_9 e = .gap ↔
      check_472da91e071c_9.actions ≠ [] ∧ e.scope check_472da91e071c_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_472da91e071c_9.actions, e.action s = .no) :=
  outcomes check_472da91e071c_9 e
example : tests check_472da91e071c_9 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6178817c03f9
原文节选
第二十三条（节选）　新闻媒体应当宣传与工会劳动法律监督相关的法律、法规及其实施情况，营造维护职工合法权益、构建和谐劳动关系的良好社会氛围。
核对同一事项的多项行动记录
-/
def check_6d6846166020_23 : Rule :=
  ⟨"新闻媒体应当", ["宣传与工会劳动法律监督相关的法律、法规及其实施情况", "营造维护职工合法权益、构建和谐劳动关系的良好社会氛围"]⟩
theorem rule_6d6846166020_23 (e : Evidence) :
    (review check_6d6846166020_23 e = .supported ↔
      check_6d6846166020_23.actions ≠ [] ∧ e.scope check_6d6846166020_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6d6846166020_23.actions, e.action s = .yes) ∧
    (review check_6d6846166020_23 e = .gap ↔
      check_6d6846166020_23.actions ≠ [] ∧ e.scope check_6d6846166020_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6d6846166020_23.actions, e.action s = .no) :=
  outcomes check_6d6846166020_23 e
example : tests check_6d6846166020_23 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会、文学艺术界联合会、社会科学界联合会、科学技术协会、残疾人联合会、归国华侨联合会、红十字会等团体应当发挥各自优势，做好相应的志愿服务工作。
核对同一事项的多项行动记录
-/
def check_bc1e5508ad48_6 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、文学艺术界联合会、社会科学界联合会、科学技术协会、残疾人联合会、归国华侨联合会、红十字会等团体应当", ["发挥各自优势", "做好相应的志愿服务工作"]⟩
theorem rule_bc1e5508ad48_6 (e : Evidence) :
    (review check_bc1e5508ad48_6 e = .supported ↔
      check_bc1e5508ad48_6.actions ≠ [] ∧ e.scope check_bc1e5508ad48_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bc1e5508ad48_6.actions, e.action s = .yes) ∧
    (review check_bc1e5508ad48_6 e = .gap ↔
      check_bc1e5508ad48_6.actions ≠ [] ∧ e.scope check_bc1e5508ad48_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bc1e5508ad48_6.actions, e.action s = .no) :=
  outcomes check_bc1e5508ad48_6 e
example : tests check_bc1e5508ad48_6 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山东省新旧动能转换促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd74644961896
原文节选
第九条（节选）　国有企业应当健全现代企业制度，完善市场化经营机制，健全中长期激励措施，实行企业经理层成员任期制和契约化管理，推行职业经理人制度，增强国有企业活力。
核对同一事项的多项行动记录
-/
def check_1de61ddd5cf9_9 : Rule :=
  ⟨"国有企业应当", ["健全现代企业制度", "完善市场化经营机制", "健全中长期激励措施", "实行企业经理层成员任期制和契约化管理", "推行职业经理人制度", "增强国有企业活力"]⟩
theorem rule_1de61ddd5cf9_9 (e : Evidence) :
    (review check_1de61ddd5cf9_9 e = .supported ↔
      check_1de61ddd5cf9_9.actions ≠ [] ∧ e.scope check_1de61ddd5cf9_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1de61ddd5cf9_9.actions, e.action s = .yes) ∧
    (review check_1de61ddd5cf9_9 e = .gap ↔
      check_1de61ddd5cf9_9.actions ≠ [] ∧ e.scope check_1de61ddd5cf9_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1de61ddd5cf9_9.actions, e.action s = .no) :=
  outcomes check_1de61ddd5cf9_9 e
example : tests check_1de61ddd5cf9_9 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第三条（节选）　保护未成年人是全社会的共同责任，应当坚持最有利于未成年人的原则，依法保障未成年人平等享有生存权、发展权、受保护权、参与权等各项权利。
核对同一事项的多项行动记录
-/
def check_bb709dcc5de3_3 : Rule :=
  ⟨"保护未成年人是全社会的共同责任，应当", ["坚持最有利于未成年人的原则", "依法保障未成年人平等享有生存权、发展权、受保护权、参与权等各项权利"]⟩
theorem rule_bb709dcc5de3_3 (e : Evidence) :
    (review check_bb709dcc5de3_3 e = .supported ↔
      check_bb709dcc5de3_3.actions ≠ [] ∧ e.scope check_bb709dcc5de3_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bb709dcc5de3_3.actions, e.action s = .yes) ∧
    (review check_bb709dcc5de3_3 e = .gap ↔
      check_bb709dcc5de3_3.actions ≠ [] ∧ e.scope check_bb709dcc5de3_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bb709dcc5de3_3.actions, e.action s = .no) :=
  outcomes check_bb709dcc5de3_3 e
example : tests check_bb709dcc5de3_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山东省村务公开条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe526532e29
原文节选
第三条（节选）　村务公开应当坚持全面、真实、及时、规范的原则，实行事前、事中、事后全过程公开。
核对同一事项的多项行动记录
-/
def check_73c4da83116c_3 : Rule :=
  ⟨"村务公开应当", ["坚持全面、真实、及时、规范的原则", "实行事前、事中、事后全过程公开"]⟩
theorem rule_73c4da83116c_3 (e : Evidence) :
    (review check_73c4da83116c_3 e = .supported ↔
      check_73c4da83116c_3.actions ≠ [] ∧ e.scope check_73c4da83116c_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_73c4da83116c_3.actions, e.action s = .yes) ∧
    (review check_73c4da83116c_3 e = .gap ↔
      check_73c4da83116c_3.actions ≠ [] ∧ e.scope check_73c4da83116c_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_73c4da83116c_3.actions, e.action s = .no) :=
  outcomes check_73c4da83116c_3 e
example : tests check_73c4da83116c_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第三十五条（节选）　县级以上人民政府、人民法院应当建立健全企业破产联动协同工作机制，统筹协调破产程序中的企业注销、涉税事项处理、资产处置、职工权益保护等问题，提高企业破产办理便利化程度。
核对同一事项的多项行动记录
-/
def check_84990a8038d7_35 : Rule :=
  ⟨"县级以上人民政府、人民法院应当", ["建立健全企业破产联动协同工作机制", "统筹协调破产程序中的企业注销、涉税事项处理、资产处置、职工权益保护等问题", "提高企业破产办理便利化程度"]⟩
theorem rule_84990a8038d7_35 (e : Evidence) :
    (review check_84990a8038d7_35 e = .supported ↔
      check_84990a8038d7_35.actions ≠ [] ∧ e.scope check_84990a8038d7_35.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_84990a8038d7_35.actions, e.action s = .yes) ∧
    (review check_84990a8038d7_35 e = .gap ↔
      check_84990a8038d7_35.actions ≠ [] ∧ e.scope check_84990a8038d7_35.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_84990a8038d7_35.actions, e.action s = .no) :=
  outcomes check_84990a8038d7_35 e
example : tests check_84990a8038d7_35 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第二十九条（节选）　依法有偿使用测绘成果的，使用人与测绘项目出资人应当签订书面协议，明确双方的权利和义务。
核对同一事项的多项行动记录
-/
def check_c01ec17fe3ce_29 : Rule :=
  ⟨"依法有偿使用测绘成果的，使用人与测绘项目出资人应当", ["签订书面协议", "明确双方的权利和义务"]⟩
theorem rule_c01ec17fe3ce_29 (e : Evidence) :
    (review check_c01ec17fe3ce_29 e = .supported ↔
      check_c01ec17fe3ce_29.actions ≠ [] ∧ e.scope check_c01ec17fe3ce_29.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c01ec17fe3ce_29.actions, e.action s = .yes) ∧
    (review check_c01ec17fe3ce_29 e = .gap ↔
      check_c01ec17fe3ce_29.actions ≠ [] ∧ e.scope check_c01ec17fe3ce_29.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c01ec17fe3ce_29.actions, e.action s = .no) :=
  outcomes check_c01ec17fe3ce_29 e
example : tests check_c01ec17fe3ce_29 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第六十一条（节选）　县级以上人民政府有关部门制定、调整关系消费者切身利益的公用事业价格、公益服务价格、垄断经营商品价格等政府指导价、政府定价，应当进行公开听证，征求消费者和消费者协会等组织的意见。
核对同一事项的多项行动记录
-/
def check_4ff885f9e29d_61 : Rule :=
  ⟨"县级以上人民政府有关部门制定、调整关系消费者切身利益的公用事业价格、公益服务价格、垄断经营商品价格等政府指导价、政府定价，应当", ["进行公开听证", "征求消费者和消费者协会等组织的意见"]⟩
theorem rule_4ff885f9e29d_61 (e : Evidence) :
    (review check_4ff885f9e29d_61 e = .supported ↔
      check_4ff885f9e29d_61.actions ≠ [] ∧ e.scope check_4ff885f9e29d_61.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4ff885f9e29d_61.actions, e.action s = .yes) ∧
    (review check_4ff885f9e29d_61 e = .gap ↔
      check_4ff885f9e29d_61.actions ≠ [] ∧ e.scope check_4ff885f9e29d_61.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4ff885f9e29d_61.actions, e.action s = .no) :=
  outcomes check_4ff885f9e29d_61 e
example : tests check_4ff885f9e29d_61 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第四条（节选）　物业管理应当坚持以人为本，实行业主自治与专业服务、社区管理相结合的原则。
核对同一事项的多项行动记录
-/
def check_4a45af942e52_4 : Rule :=
  ⟨"物业管理应当", ["坚持以人为本", "实行业主自治与专业服务、社区管理相结合的原则"]⟩
theorem rule_4a45af942e52_4 (e : Evidence) :
    (review check_4a45af942e52_4 e = .supported ↔
      check_4a45af942e52_4.actions ≠ [] ∧ e.scope check_4a45af942e52_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4a45af942e52_4.actions, e.action s = .yes) ∧
    (review check_4a45af942e52_4 e = .gap ↔
      check_4a45af942e52_4.actions ≠ [] ∧ e.scope check_4a45af942e52_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4a45af942e52_4.actions, e.action s = .no) :=
  outcomes check_4a45af942e52_4 e
example : tests check_4a45af942e52_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第三条（节选）　电力设施和电能保护工作，应当坚持预防为主、防治结合、综合治理，实行政府、电力设施产权人和群众相结合的原则。
核对同一事项的多项行动记录
-/
def check_eb386d22c9e8_3 : Rule :=
  ⟨"电力设施和电能保护工作，应当", ["坚持预防为主、防治结合、综合治理", "实行政府、电力设施产权人和群众相结合的原则"]⟩
theorem rule_eb386d22c9e8_3 (e : Evidence) :
    (review check_eb386d22c9e8_3 e = .supported ↔
      check_eb386d22c9e8_3.actions ≠ [] ∧ e.scope check_eb386d22c9e8_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_eb386d22c9e8_3.actions, e.action s = .yes) ∧
    (review check_eb386d22c9e8_3 e = .gap ↔
      check_eb386d22c9e8_3.actions ≠ [] ∧ e.scope check_eb386d22c9e8_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_eb386d22c9e8_3.actions, e.action s = .no) :=
  outcomes check_eb386d22c9e8_3 e
example : tests check_eb386d22c9e8_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第三十二条（节选）　县级以上社会科学界联合会应当培育和推广受众面大、社会认可度高的社会科学普及品牌，增强社会科学普及工作的吸引力和影响力。
核对同一事项的多项行动记录
-/
def check_43925676c8d7_32 : Rule :=
  ⟨"县级以上社会科学界联合会应当", ["培育和推广受众面大、社会认可度高的社会科学普及品牌", "增强社会科学普及工作的吸引力和影响力"]⟩
theorem rule_43925676c8d7_32 (e : Evidence) :
    (review check_43925676c8d7_32 e = .supported ↔
      check_43925676c8d7_32.actions ≠ [] ∧ e.scope check_43925676c8d7_32.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_43925676c8d7_32.actions, e.action s = .yes) ∧
    (review check_43925676c8d7_32 e = .gap ↔
      check_43925676c8d7_32.actions ≠ [] ∧ e.scope check_43925676c8d7_32.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_43925676c8d7_32.actions, e.action s = .no) :=
  outcomes check_43925676c8d7_32 e
example : tests check_43925676c8d7_32 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第三条（节选）　职业教育必须坚持中国共产党的领导，坚持社会主义办学方向，贯彻国家的教育方针，坚持立德树人、德技并修，坚持产教融合、校企合作，坚持面向市场、促进就业，坚持面向实践、强化能力，坚持面向人人、因材施教。
核对同一事项的多项行动记录
-/
def check_e10d17b81038_3 : Rule :=
  ⟨"职业教育必须", ["坚持中国共产党的领导", "坚持社会主义办学方向", "贯彻国家的教育方针", "坚持立德树人、德技并修", "坚持产教融合、校企合作", "坚持面向市场、促进就业", "坚持面向实践、强化能力", "坚持面向人人、因材施教"]⟩
theorem rule_e10d17b81038_3 (e : Evidence) :
    (review check_e10d17b81038_3 e = .supported ↔
      check_e10d17b81038_3.actions ≠ [] ∧ e.scope check_e10d17b81038_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e10d17b81038_3.actions, e.action s = .yes) ∧
    (review check_e10d17b81038_3 e = .gap ↔
      check_e10d17b81038_3.actions ≠ [] ∧ e.scope check_e10d17b81038_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e10d17b81038_3.actions, e.action s = .no) :=
  outcomes check_e10d17b81038_3 e
example : tests check_e10d17b81038_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第二十三条（节选）　西海岸新区应当发挥经济技术开发区、国际合作园区、海关特殊监管区等经济功能区的示范引领作用，建设具有国际竞争力的高水平园区。
核对同一事项的多项行动记录
-/
def check_6408202c07ad_23 : Rule :=
  ⟨"西海岸新区应当", ["发挥经济技术开发区、国际合作园区、海关特殊监管区等经济功能区的示范引领作用", "建设具有国际竞争力的高水平园区"]⟩
theorem rule_6408202c07ad_23 (e : Evidence) :
    (review check_6408202c07ad_23 e = .supported ↔
      check_6408202c07ad_23.actions ≠ [] ∧ e.scope check_6408202c07ad_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6408202c07ad_23.actions, e.action s = .yes) ∧
    (review check_6408202c07ad_23 e = .gap ↔
      check_6408202c07ad_23.actions ≠ [] ∧ e.scope check_6408202c07ad_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6408202c07ad_23.actions, e.action s = .no) :=
  outcomes check_6408202c07ad_23 e
example : tests check_6408202c07ad_23 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山东省黄河三角洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9cc6320d7c
原文节选
第三十条（节选）　黄河三角洲生态修复工作应当坚持山水林田湖草沙系统治理，遵循自然恢复为主、自然恢复与人工修复相结合的原则。
核对同一事项的多项行动记录
-/
def check_f5922f2417db_30 : Rule :=
  ⟨"黄河三角洲生态修复工作应当", ["坚持山水林田湖草沙系统治理", "遵循自然恢复为主、自然恢复与人工修复相结合的原则"]⟩
theorem rule_f5922f2417db_30 (e : Evidence) :
    (review check_f5922f2417db_30 e = .supported ↔
      check_f5922f2417db_30.actions ≠ [] ∧ e.scope check_f5922f2417db_30.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f5922f2417db_30.actions, e.action s = .yes) ∧
    (review check_f5922f2417db_30 e = .gap ↔
      check_f5922f2417db_30.actions ≠ [] ∧ e.scope check_f5922f2417db_30.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f5922f2417db_30.actions, e.action s = .no) :=
  outcomes check_f5922f2417db_30 e
example : tests check_f5922f2417db_30 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
