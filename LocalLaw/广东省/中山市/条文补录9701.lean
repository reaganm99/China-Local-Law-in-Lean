import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会、工商业联合会、科学技术协会、社会科学界联合会、文学艺术界联合会、归国华侨联合会等人民团体以及行业协会应当发挥自身优势，联系服务各类人才，开展相关领域的人才工作。
应为事项正反记录核对
-/
def check_cc1e4a14e134_6 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、工商业联合会、科学技术协会、社会科学界联合会、文学艺术界联合会、归国华侨联合会等人民团体以及行业协会", .duty, "发挥自身优势，联系服务各类人才，开展相关领域的人才工作"⟩
theorem rule_cc1e4a14e134_6 (e : Evidence) :
    (review check_cc1e4a14e134_6 e = present check_cc1e4a14e134_6.mode ↔ eligible check_cc1e4a14e134_6 e ∧
      e.confirms check_cc1e4a14e134_6.conduct = .yes ∧ e.refutes check_cc1e4a14e134_6.conduct = .no) ∧
    (review check_cc1e4a14e134_6 e = absent check_cc1e4a14e134_6.mode ↔ eligible check_cc1e4a14e134_6 e ∧
      e.confirms check_cc1e4a14e134_6.conduct = .no ∧ e.refutes check_cc1e4a14e134_6.conduct = .yes) ∧
    (review check_cc1e4a14e134_6 e = .conflict ↔ eligible check_cc1e4a14e134_6 e ∧
      e.confirms check_cc1e4a14e134_6.conduct = .yes ∧ e.refutes check_cc1e4a14e134_6.conduct = .yes) :=
  outcomes check_cc1e4a14e134_6 e
example : tests check_cc1e4a14e134_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第十四条（节选）　市、镇人民政府应当构建亲清新型政商关系，建立常态化的政企沟通机制，加强与市场主体沟通，听取、收集市场主体的意见和诉求，及时依法协调解决市场主体的困难和问题。
应为事项正反记录核对
-/
def check_29b4573f3cc0_14 : Rule :=
  ⟨"市、镇人民政府", .duty, "构建亲清新型政商关系，建立常态化的政企沟通机制，加强与市场主体沟通，听取、收集市场主体的意见和诉求，及时依法协调解决市场主体的困难和问题"⟩
theorem rule_29b4573f3cc0_14 (e : Evidence) :
    (review check_29b4573f3cc0_14 e = present check_29b4573f3cc0_14.mode ↔ eligible check_29b4573f3cc0_14 e ∧
      e.confirms check_29b4573f3cc0_14.conduct = .yes ∧ e.refutes check_29b4573f3cc0_14.conduct = .no) ∧
    (review check_29b4573f3cc0_14 e = absent check_29b4573f3cc0_14.mode ↔ eligible check_29b4573f3cc0_14 e ∧
      e.confirms check_29b4573f3cc0_14.conduct = .no ∧ e.refutes check_29b4573f3cc0_14.conduct = .yes) ∧
    (review check_29b4573f3cc0_14 e = .conflict ↔ eligible check_29b4573f3cc0_14 e ∧
      e.confirms check_29b4573f3cc0_14.conduct = .yes ∧ e.refutes check_29b4573f3cc0_14.conduct = .yes) :=
  outcomes check_29b4573f3cc0_14 e
example : tests check_29b4573f3cc0_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第十七条（节选）　公共供水设施由供水企业负责经营管理，确保安全运行，供水企业应当按照相关技术标准和规范对公共供水设施进行定期检查维修，所需费用由供水企业承担。
应为事项正反记录核对
-/
def check_16538e860a12_17 : Rule :=
  ⟨"公共供水设施由供水企业负责经营管理，确保安全运行，供水企业", .duty, "按照相关技术标准和规范对公共供水设施进行定期检查维修，所需费用由供水企业承担"⟩
theorem rule_16538e860a12_17 (e : Evidence) :
    (review check_16538e860a12_17 e = present check_16538e860a12_17.mode ↔ eligible check_16538e860a12_17 e ∧
      e.confirms check_16538e860a12_17.conduct = .yes ∧ e.refutes check_16538e860a12_17.conduct = .no) ∧
    (review check_16538e860a12_17 e = absent check_16538e860a12_17.mode ↔ eligible check_16538e860a12_17 e ∧
      e.confirms check_16538e860a12_17.conduct = .no ∧ e.refutes check_16538e860a12_17.conduct = .yes) ∧
    (review check_16538e860a12_17 e = .conflict ↔ eligible check_16538e860a12_17 e ∧
      e.confirms check_16538e860a12_17.conduct = .yes ∧ e.refutes check_16538e860a12_17.conduct = .yes) :=
  outcomes check_16538e860a12_17 e
example : tests check_16538e860a12_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文节选
第十九条（节选）　市、镇人民政府及街道办事处应当根据本条例的规定和不文明行为重点治理清单，建立健全协调联动综合整治工作机制，开展重点监管、联合执法和专项整治。
应为事项正反记录核对
-/
def check_26b1e29f03cf_19 : Rule :=
  ⟨"市、镇人民政府及街道办事处", .duty, "根据本条例的规定和不文明行为重点治理清单，建立健全协调联动综合整治工作机制，开展重点监管、联合执法和专项整治"⟩
theorem rule_26b1e29f03cf_19 (e : Evidence) :
    (review check_26b1e29f03cf_19 e = present check_26b1e29f03cf_19.mode ↔ eligible check_26b1e29f03cf_19 e ∧
      e.confirms check_26b1e29f03cf_19.conduct = .yes ∧ e.refutes check_26b1e29f03cf_19.conduct = .no) ∧
    (review check_26b1e29f03cf_19 e = absent check_26b1e29f03cf_19.mode ↔ eligible check_26b1e29f03cf_19 e ∧
      e.confirms check_26b1e29f03cf_19.conduct = .no ∧ e.refutes check_26b1e29f03cf_19.conduct = .yes) ∧
    (review check_26b1e29f03cf_19 e = .conflict ↔ eligible check_26b1e29f03cf_19 e ∧
      e.confirms check_26b1e29f03cf_19.conduct = .yes ∧ e.refutes check_26b1e29f03cf_19.conduct = .yes) :=
  outcomes check_26b1e29f03cf_19 e
example : tests check_26b1e29f03cf_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第三条（节选）　水环境保护应当坚持政府主导、公众参与、统筹规划、系统治理、生态优先的原则，着力改善水环境。
应为事项正反记录核对
-/
def check_a0789d8a85d8_3 : Rule :=
  ⟨"水环境保护", .duty, "坚持政府主导、公众参与、统筹规划、系统治理、生态优先的原则，着力改善水环境"⟩
theorem rule_a0789d8a85d8_3 (e : Evidence) :
    (review check_a0789d8a85d8_3 e = present check_a0789d8a85d8_3.mode ↔ eligible check_a0789d8a85d8_3 e ∧
      e.confirms check_a0789d8a85d8_3.conduct = .yes ∧ e.refutes check_a0789d8a85d8_3.conduct = .no) ∧
    (review check_a0789d8a85d8_3 e = absent check_a0789d8a85d8_3.mode ↔ eligible check_a0789d8a85d8_3 e ∧
      e.confirms check_a0789d8a85d8_3.conduct = .no ∧ e.refutes check_a0789d8a85d8_3.conduct = .yes) ∧
    (review check_a0789d8a85d8_3 e = .conflict ↔ eligible check_a0789d8a85d8_3 e ∧
      e.confirms check_a0789d8a85d8_3.conduct = .yes ∧ e.refutes check_a0789d8a85d8_3.conduct = .yes) :=
  outcomes check_a0789d8a85d8_3 e
example : tests check_a0789d8a85d8_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第三十三条（节选）　市水行政主管部门应当会同市自然资源、住房和城乡建设、交通运输等有关主管部门和有关镇人民政府综合考虑自然水系行洪、排涝、航运、水生态、水景观等因素编制内河涌岸线规划，划定内河涌宽度规划控制线，报市人民政府批准。
应为事项正反记录核对
-/
def check_a0789d8a85d8_33 : Rule :=
  ⟨"市水行政主管部门", .duty, "会同市自然资源、住房和城乡建设、交通运输等有关主管部门和有关镇人民政府综合考虑自然水系行洪、排涝、航运、水生态、水景观等因素编制内河涌岸线规划，划定内河涌宽度规划控制线，报市人民政府批准"⟩
theorem rule_a0789d8a85d8_33 (e : Evidence) :
    (review check_a0789d8a85d8_33 e = present check_a0789d8a85d8_33.mode ↔ eligible check_a0789d8a85d8_33 e ∧
      e.confirms check_a0789d8a85d8_33.conduct = .yes ∧ e.refutes check_a0789d8a85d8_33.conduct = .no) ∧
    (review check_a0789d8a85d8_33 e = absent check_a0789d8a85d8_33.mode ↔ eligible check_a0789d8a85d8_33 e ∧
      e.confirms check_a0789d8a85d8_33.conduct = .no ∧ e.refutes check_a0789d8a85d8_33.conduct = .yes) ∧
    (review check_a0789d8a85d8_33 e = .conflict ↔ eligible check_a0789d8a85d8_33 e ∧
      e.confirms check_a0789d8a85d8_33.conduct = .yes ∧ e.refutes check_a0789d8a85d8_33.conduct = .yes) :=
  outcomes check_a0789d8a85d8_33 e
example : tests check_a0789d8a85d8_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第三十六条（节选）　市、镇人民政府应当对辖区内水体进行排查，公布黑臭水体名称、责任人及达标期限，有计划地采取控源截污、垃圾清理、清淤疏浚、生态修复等措施综合整治，每半年向社会公开治理情况。
应为事项正反记录核对
-/
def check_a0789d8a85d8_36 : Rule :=
  ⟨"市、镇人民政府", .duty, "对辖区内水体进行排查，公布黑臭水体名称、责任人及达标期限，有计划地采取控源截污、垃圾清理、清淤疏浚、生态修复等措施综合整治，每半年向社会公开治理情况"⟩
theorem rule_a0789d8a85d8_36 (e : Evidence) :
    (review check_a0789d8a85d8_36 e = present check_a0789d8a85d8_36.mode ↔ eligible check_a0789d8a85d8_36 e ∧
      e.confirms check_a0789d8a85d8_36.conduct = .yes ∧ e.refutes check_a0789d8a85d8_36.conduct = .no) ∧
    (review check_a0789d8a85d8_36 e = absent check_a0789d8a85d8_36.mode ↔ eligible check_a0789d8a85d8_36 e ∧
      e.confirms check_a0789d8a85d8_36.conduct = .no ∧ e.refutes check_a0789d8a85d8_36.conduct = .yes) ∧
    (review check_a0789d8a85d8_36 e = .conflict ↔ eligible check_a0789d8a85d8_36 e ∧
      e.confirms check_a0789d8a85d8_36.conduct = .yes ∧ e.refutes check_a0789d8a85d8_36.conduct = .yes) :=
  outcomes check_a0789d8a85d8_36 e
example : tests check_a0789d8a85d8_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
