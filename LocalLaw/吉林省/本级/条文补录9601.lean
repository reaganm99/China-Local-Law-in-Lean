import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第九条（节选）　人才培养应当坚持立德树人、德才兼备，突出经济社会发展需求导向，遵循人才成长规律，注重培养人才创新意识和创新能力，完善政产学研用相结合的协同育人模式。
核对同一事项的多项行动记录
-/
def check_50c38a60dc92_9 : Rule :=
  ⟨"人才培养应当", ["坚持立德树人、德才兼备", "突出经济社会发展需求导向", "遵循人才成长规律", "注重培养人才创新意识和创新能力", "完善政产学研用相结合的协同育人模式"]⟩
theorem rule_50c38a60dc92_9 (e : Evidence) :
    (review check_50c38a60dc92_9 e = .supported ↔
      check_50c38a60dc92_9.actions ≠ [] ∧ e.scope check_50c38a60dc92_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_50c38a60dc92_9.actions, e.action s = .yes) ∧
    (review check_50c38a60dc92_9 e = .gap ↔
      check_50c38a60dc92_9.actions ≠ [] ∧ e.scope check_50c38a60dc92_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_50c38a60dc92_9.actions, e.action s = .no) :=
  outcomes check_50c38a60dc92_9 e
example : tests check_50c38a60dc92_9 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第三十八条（节选）　人才评价应当发挥政府、用人单位、行业协会等作用，建立科学化、专业化、社会化、市场化的人才评价制度。
核对同一事项的多项行动记录
-/
def check_50c38a60dc92_38 : Rule :=
  ⟨"人才评价应当", ["发挥政府、用人单位、行业协会等作用", "建立科学化、专业化、社会化、市场化的人才评价制度"]⟩
theorem rule_50c38a60dc92_38 (e : Evidence) :
    (review check_50c38a60dc92_38 e = .supported ↔
      check_50c38a60dc92_38.actions ≠ [] ∧ e.scope check_50c38a60dc92_38.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_50c38a60dc92_38.actions, e.action s = .yes) ∧
    (review check_50c38a60dc92_38 e = .gap ↔
      check_50c38a60dc92_38.actions ≠ [] ∧ e.scope check_50c38a60dc92_38.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_50c38a60dc92_38.actions, e.action s = .no) :=
  outcomes check_50c38a60dc92_38 e
example : tests check_50c38a60dc92_38 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第三十九条（节选）　人才评价应当坚持分类评价，建立健全符合不同人才类型和岗位特点的人才评价机制。
核对同一事项的多项行动记录
-/
def check_50c38a60dc92_39 : Rule :=
  ⟨"人才评价应当", ["坚持分类评价", "建立健全符合不同人才类型和岗位特点的人才评价机制"]⟩
theorem rule_50c38a60dc92_39 (e : Evidence) :
    (review check_50c38a60dc92_39 e = .supported ↔
      check_50c38a60dc92_39.actions ≠ [] ∧ e.scope check_50c38a60dc92_39.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_50c38a60dc92_39.actions, e.action s = .yes) ∧
    (review check_50c38a60dc92_39 e = .gap ↔
      check_50c38a60dc92_39.actions ≠ [] ∧ e.scope check_50c38a60dc92_39.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_50c38a60dc92_39.actions, e.action s = .no) :=
  outcomes check_50c38a60dc92_39 e
example : tests check_50c38a60dc92_39 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第十条（节选）　县级以上人民政府及其有关部门、新闻媒体应当宣传优化营商环境的法律法规、政策措施和经验成果，推动经营主体合法经营，营造优化营商环境的良好氛围。
核对同一事项的多项行动记录
-/
def check_f3f86511181f_10 : Rule :=
  ⟨"县级以上人民政府及其有关部门、新闻媒体应当", ["宣传优化营商环境的法律法规、政策措施和经验成果", "推动经营主体合法经营", "营造优化营商环境的良好氛围"]⟩
theorem rule_f3f86511181f_10 (e : Evidence) :
    (review check_f3f86511181f_10 e = .supported ↔
      check_f3f86511181f_10.actions ≠ [] ∧ e.scope check_f3f86511181f_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f3f86511181f_10.actions, e.action s = .yes) ∧
    (review check_f3f86511181f_10 e = .gap ↔
      check_f3f86511181f_10.actions ≠ [] ∧ e.scope check_f3f86511181f_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f3f86511181f_10.actions, e.action s = .no) :=
  outcomes check_f3f86511181f_10 e
example : tests check_f3f86511181f_10 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第三十九条（节选）　各级人民政府负有编制预算职责的部门，应当制定向中小企业采购的具体方案，统筹确定采购的项目。
核对同一事项的多项行动记录
-/
def check_29f2b5dcb97a_39 : Rule :=
  ⟨"各级人民政府负有编制预算职责的部门，应当", ["制定向中小企业采购的具体方案", "统筹确定采购的项目"]⟩
theorem rule_29f2b5dcb97a_39 (e : Evidence) :
    (review check_29f2b5dcb97a_39 e = .supported ↔
      check_29f2b5dcb97a_39.actions ≠ [] ∧ e.scope check_29f2b5dcb97a_39.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_29f2b5dcb97a_39.actions, e.action s = .yes) ∧
    (review check_29f2b5dcb97a_39 e = .gap ↔
      check_29f2b5dcb97a_39.actions ≠ [] ∧ e.scope check_29f2b5dcb97a_39.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_29f2b5dcb97a_39.actions, e.action s = .no) :=
  outcomes check_29f2b5dcb97a_39 e
example : tests check_29f2b5dcb97a_39 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文节选
第十九条（节选）　倡导开展家庭阅读，未成年人监护人应当发挥言传身教作用，培育良好家风，促进未成年人阅读习惯养成。
核对同一事项的多项行动记录
-/
def check_e2c4a707c4fe_19 : Rule :=
  ⟨"倡导开展家庭阅读，未成年人监护人应当", ["发挥言传身教作用", "培育良好家风", "促进未成年人阅读习惯养成"]⟩
theorem rule_e2c4a707c4fe_19 (e : Evidence) :
    (review check_e2c4a707c4fe_19 e = .supported ↔
      check_e2c4a707c4fe_19.actions ≠ [] ∧ e.scope check_e2c4a707c4fe_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e2c4a707c4fe_19.actions, e.action s = .yes) ∧
    (review check_e2c4a707c4fe_19 e = .gap ↔
      check_e2c4a707c4fe_19.actions ≠ [] ∧ e.scope check_e2c4a707c4fe_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e2c4a707c4fe_19.actions, e.action s = .no) :=
  outcomes check_e2c4a707c4fe_19 e
example : tests check_e2c4a707c4fe_19 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第四条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，保障和推进本省高质量发展。
核对同一事项的多项行动记录
-/
def check_cd18224d19e5_4 : Rule :=
  ⟨"地方立法应当", ["坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "保障和推进本省高质量发展"]⟩
theorem rule_cd18224d19e5_4 (e : Evidence) :
    (review check_cd18224d19e5_4 e = .supported ↔
      check_cd18224d19e5_4.actions ≠ [] ∧ e.scope check_cd18224d19e5_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_cd18224d19e5_4.actions, e.action s = .yes) ∧
    (review check_cd18224d19e5_4 e = .gap ↔
      check_cd18224d19e5_4.actions ≠ [] ∧ e.scope check_cd18224d19e5_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_cd18224d19e5_4.actions, e.action s = .no) :=
  outcomes check_cd18224d19e5_4 e
example : tests check_cd18224d19e5_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第十二条（节选）　城市供水应当建设两个以上供水水源工程，保障城市供水安全。
核对同一事项的多项行动记录
-/
def check_417957edae3a_12 : Rule :=
  ⟨"城市供水应当", ["建设两个以上供水水源工程", "保障城市供水安全"]⟩
theorem rule_417957edae3a_12 (e : Evidence) :
    (review check_417957edae3a_12 e = .supported ↔
      check_417957edae3a_12.actions ≠ [] ∧ e.scope check_417957edae3a_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_417957edae3a_12.actions, e.action s = .yes) ∧
    (review check_417957edae3a_12 e = .gap ↔
      check_417957edae3a_12.actions ≠ [] ∧ e.scope check_417957edae3a_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_417957edae3a_12.actions, e.action s = .no) :=
  outcomes check_417957edae3a_12 e
example : tests check_417957edae3a_12 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第三条（节选）　松花江流域水生态环境保护，应当坚持山水林田湖草沙是生命共同体的理念，遵循统筹协调、科学规划、生态优先、绿色发展、系统治理、社会参与的原则。
核对同一事项的多项行动记录
-/
def check_d30df981da4e_3 : Rule :=
  ⟨"松花江流域水生态环境保护，应当", ["坚持山水林田湖草沙是生命共同体的理念", "遵循统筹协调、科学规划、生态优先、绿色发展、系统治理、社会参与的原则"]⟩
theorem rule_d30df981da4e_3 (e : Evidence) :
    (review check_d30df981da4e_3 e = .supported ↔
      check_d30df981da4e_3.actions ≠ [] ∧ e.scope check_d30df981da4e_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d30df981da4e_3.actions, e.action s = .yes) ∧
    (review check_d30df981da4e_3 e = .gap ↔
      check_d30df981da4e_3.actions ≠ [] ∧ e.scope check_d30df981da4e_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d30df981da4e_3.actions, e.action s = .no) :=
  outcomes check_d30df981da4e_3 e
example : tests check_d30df981da4e_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第三条（节选）　民族团结进步事业应当坚持正确的中华民族历史观，增强对中华民族的认同感和自豪感。
核对同一事项的多项行动记录
-/
def check_a981f432ac65_3 : Rule :=
  ⟨"民族团结进步事业应当", ["坚持正确的中华民族历史观", "增强对中华民族的认同感和自豪感"]⟩
theorem rule_a981f432ac65_3 (e : Evidence) :
    (review check_a981f432ac65_3 e = .supported ↔
      check_a981f432ac65_3.actions ≠ [] ∧ e.scope check_a981f432ac65_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a981f432ac65_3.actions, e.action s = .yes) ∧
    (review check_a981f432ac65_3 e = .gap ↔
      check_a981f432ac65_3.actions ≠ [] ∧ e.scope check_a981f432ac65_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a981f432ac65_3.actions, e.action s = .no) :=
  outcomes check_a981f432ac65_3 e
example : tests check_a981f432ac65_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第六条（节选）　民族团结进步事业应当坚持增进共同性、尊重和包容差异性，促进各民族守望相助、和谐共处，维护中华民族大团结。
核对同一事项的多项行动记录
-/
def check_a981f432ac65_6 : Rule :=
  ⟨"民族团结进步事业应当", ["坚持增进共同性、尊重和包容差异性", "促进各民族守望相助、和谐共处", "维护中华民族大团结"]⟩
theorem rule_a981f432ac65_6 (e : Evidence) :
    (review check_a981f432ac65_6 e = .supported ↔
      check_a981f432ac65_6.actions ≠ [] ∧ e.scope check_a981f432ac65_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a981f432ac65_6.actions, e.action s = .yes) ∧
    (review check_a981f432ac65_6 e = .gap ↔
      check_a981f432ac65_6.actions ≠ [] ∧ e.scope check_a981f432ac65_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a981f432ac65_6.actions, e.action s = .no) :=
  outcomes check_a981f432ac65_6 e
example : tests check_a981f432ac65_6 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第七条（节选）　民族团结进步事业应当坚持维护国家统一，坚持各民族一律平等，坚持和完善民族区域自治制度，坚持依法治理民族事务，推动各民族共同团结奋斗、共同繁荣发展。
核对同一事项的多项行动记录
-/
def check_a981f432ac65_7 : Rule :=
  ⟨"民族团结进步事业应当", ["坚持维护国家统一", "坚持各民族一律平等", "坚持和完善民族区域自治制度", "坚持依法治理民族事务", "推动各民族共同团结奋斗、共同繁荣发展"]⟩
theorem rule_a981f432ac65_7 (e : Evidence) :
    (review check_a981f432ac65_7 e = .supported ↔
      check_a981f432ac65_7.actions ≠ [] ∧ e.scope check_a981f432ac65_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a981f432ac65_7.actions, e.action s = .yes) ∧
    (review check_a981f432ac65_7 e = .gap ↔
      check_a981f432ac65_7.actions ≠ [] ∧ e.scope check_a981f432ac65_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a981f432ac65_7.actions, e.action s = .no) :=
  outcomes check_a981f432ac65_7 e
example : tests check_a981f432ac65_7 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第二十二条（节选）　因经营性活动需要提供水文专项咨询服务的，当事人双方应当签订有偿服务合同，明确双方的权利和义务。
核对同一事项的多项行动记录
-/
def check_fdf66984b7a3_22 : Rule :=
  ⟨"因经营性活动需要提供水文专项咨询服务的，当事人双方应当", ["签订有偿服务合同", "明确双方的权利和义务"]⟩
theorem rule_fdf66984b7a3_22 (e : Evidence) :
    (review check_fdf66984b7a3_22 e = .supported ↔
      check_fdf66984b7a3_22.actions ≠ [] ∧ e.scope check_fdf66984b7a3_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fdf66984b7a3_22.actions, e.action s = .yes) ∧
    (review check_fdf66984b7a3_22 e = .gap ↔
      check_fdf66984b7a3_22.actions ≠ [] ∧ e.scope check_fdf66984b7a3_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fdf66984b7a3_22.actions, e.action s = .no) :=
  outcomes check_fdf66984b7a3_22 e
example : tests check_fdf66984b7a3_22 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第五十条（节选）　大众传播媒介应当发挥舆论监督作用，设立消费维权专栏，宣传保护消费者合法权益的法律、法规和消费维权知识，发布保护消费者合法权益的信息。
核对同一事项的多项行动记录
-/
def check_e9cd50e8c94a_50 : Rule :=
  ⟨"大众传播媒介应当", ["发挥舆论监督作用", "设立消费维权专栏", "宣传保护消费者合法权益的法律、法规和消费维权知识", "发布保护消费者合法权益的信息"]⟩
theorem rule_e9cd50e8c94a_50 (e : Evidence) :
    (review check_e9cd50e8c94a_50 e = .supported ↔
      check_e9cd50e8c94a_50.actions ≠ [] ∧ e.scope check_e9cd50e8c94a_50.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e9cd50e8c94a_50.actions, e.action s = .yes) ∧
    (review check_e9cd50e8c94a_50 e = .gap ↔
      check_e9cd50e8c94a_50.actions ≠ [] ∧ e.scope check_e9cd50e8c94a_50.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e9cd50e8c94a_50.actions, e.action s = .no) :=
  outcomes check_e9cd50e8c94a_50 e
example : tests check_e9cd50e8c94a_50 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第四十条（节选）　企业、高等院校、科研机构以及其他从事知识产权相关活动的单位和个人应当增强知识产权保护意识和能力，依法履行知识产权保护义务。
核对同一事项的多项行动记录
-/
def check_ac3a896e93af_40 : Rule :=
  ⟨"企业、高等院校、科研机构以及其他从事知识产权相关活动的单位和个人应当", ["增强知识产权保护意识和能力", "依法履行知识产权保护义务"]⟩
theorem rule_ac3a896e93af_40 (e : Evidence) :
    (review check_ac3a896e93af_40 e = .supported ↔
      check_ac3a896e93af_40.actions ≠ [] ∧ e.scope check_ac3a896e93af_40.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ac3a896e93af_40.actions, e.action s = .yes) ∧
    (review check_ac3a896e93af_40 e = .gap ↔
      check_ac3a896e93af_40.actions ≠ [] ∧ e.scope check_ac3a896e93af_40.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ac3a896e93af_40.actions, e.action s = .no) :=
  outcomes check_ac3a896e93af_40 e
example : tests check_ac3a896e93af_40 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《吉林省矿产资源开发利用保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aab530989
原文节选
第十三条（节选）　采矿权人应当建立健全地质测量规章制度，配备地质、测量、采矿安全等专业技术人员，加强矿产资源开采的技术管理。
核对同一事项的多项行动记录
-/
def check_60f8bc77ca1d_13 : Rule :=
  ⟨"采矿权人应当", ["建立健全地质测量规章制度", "配备地质、测量、采矿安全等专业技术人员", "加强矿产资源开采的技术管理"]⟩
theorem rule_60f8bc77ca1d_13 (e : Evidence) :
    (review check_60f8bc77ca1d_13 e = .supported ↔
      check_60f8bc77ca1d_13.actions ≠ [] ∧ e.scope check_60f8bc77ca1d_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_60f8bc77ca1d_13.actions, e.action s = .yes) ∧
    (review check_60f8bc77ca1d_13 e = .gap ↔
      check_60f8bc77ca1d_13.actions ≠ [] ∧ e.scope check_60f8bc77ca1d_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_60f8bc77ca1d_13.actions, e.action s = .no) :=
  outcomes check_60f8bc77ca1d_13 e
example : tests check_60f8bc77ca1d_13 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第四条（节选）　红色资源保护传承，应当坚持中国共产党的领导，坚持尊重史实、科学认定、依法保护、规范管理、科学利用、永续传承，实行党委领导、政府负责、部门协同、社会参与的工作机制。
核对同一事项的多项行动记录
-/
def check_72d025b3457e_4 : Rule :=
  ⟨"红色资源保护传承，应当", ["坚持中国共产党的领导", "坚持尊重史实、科学认定、依法保护、规范管理、科学利用、永续传承", "实行党委领导、政府负责、部门协同、社会参与的工作机制"]⟩
theorem rule_72d025b3457e_4 (e : Evidence) :
    (review check_72d025b3457e_4 e = .supported ↔
      check_72d025b3457e_4.actions ≠ [] ∧ e.scope check_72d025b3457e_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_72d025b3457e_4.actions, e.action s = .yes) ∧
    (review check_72d025b3457e_4 e = .gap ↔
      check_72d025b3457e_4.actions ≠ [] ∧ e.scope check_72d025b3457e_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_72d025b3457e_4.actions, e.action s = .no) :=
  outcomes check_72d025b3457e_4 e
example : tests check_72d025b3457e_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第三十条（节选）　绿色建筑发展应当坚持因地制宜、被动优先、主动优化，推广应用自然通风、自然采光、雨水收集、余热利用、中水回用、热回收利用和可再生能源利用等先进、适用技术。
核对同一事项的多项行动记录
-/
def check_f4c0d6af6ef0_30 : Rule :=
  ⟨"绿色建筑发展应当", ["坚持因地制宜、被动优先、主动优化", "推广应用自然通风、自然采光、雨水收集、余热利用、中水回用、热回收利用和可再生能源利用等先进、适用技术"]⟩
theorem rule_f4c0d6af6ef0_30 (e : Evidence) :
    (review check_f4c0d6af6ef0_30 e = .supported ↔
      check_f4c0d6af6ef0_30.actions ≠ [] ∧ e.scope check_f4c0d6af6ef0_30.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f4c0d6af6ef0_30.actions, e.action s = .yes) ∧
    (review check_f4c0d6af6ef0_30 e = .gap ↔
      check_f4c0d6af6ef0_30.actions ≠ [] ∧ e.scope check_f4c0d6af6ef0_30.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f4c0d6af6ef0_30.actions, e.action s = .no) :=
  outcomes check_f4c0d6af6ef0_30 e
example : tests check_f4c0d6af6ef0_30 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第三条（节选）　铁路安全管理应当坚持安全第一、预防为主、综合治理的方针，建立健全铁路安全有关生产经营单位负责、政府监管、行业自律和社会监督的工作机制。
核对同一事项的多项行动记录
-/
def check_72b5d14dd88c_3 : Rule :=
  ⟨"铁路安全管理应当", ["坚持安全第一、预防为主、综合治理的方针", "建立健全铁路安全有关生产经营单位负责、政府监管、行业自律和社会监督的工作机制"]⟩
theorem rule_72b5d14dd88c_3 (e : Evidence) :
    (review check_72b5d14dd88c_3 e = .supported ↔
      check_72b5d14dd88c_3.actions ≠ [] ∧ e.scope check_72b5d14dd88c_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_72b5d14dd88c_3.actions, e.action s = .yes) ∧
    (review check_72b5d14dd88c_3 e = .gap ↔
      check_72b5d14dd88c_3.actions ≠ [] ∧ e.scope check_72b5d14dd88c_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_72b5d14dd88c_3.actions, e.action s = .no) :=
  outcomes check_72b5d14dd88c_3 e
example : tests check_72b5d14dd88c_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
