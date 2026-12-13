import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第四十七条（节选）　省人民代表大会补选常务委员会主任、副主任、秘书长、委员，省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长时，候选人人数可以多于应选人数，也可以同应选人数相等。
同句分段核对可选行为与可选行为
-/
def check_54d1c01650ec_47 : Rule :=
  ⟨⟨"省人民代表大会补选常务委员会主任、副主任、秘书长、委员，省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长时，候选人人数", .option, "多于应选人数"⟩, ⟨"也", .option, "同应选人数相等"⟩⟩
theorem rule_54d1c01650ec_47 (a b : Evidence) :
    review check_54d1c01650ec_47 a b =
      (interpret check_54d1c01650ec_47.first.mode .yes, interpret check_54d1c01650ec_47.second.mode .yes) ↔
      (a.applies check_54d1c01650ec_47.first = .yes ∧ a.occurrence check_54d1c01650ec_47.first = .yes) ∧
      (b.applies check_54d1c01650ec_47.second = .yes ∧ b.occurrence check_54d1c01650ec_47.second = .yes) :=
  review_iff check_54d1c01650ec_47 a b
example : tests check_54d1c01650ec_47 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《山东省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282418f9664b
原文节选
第八条（节选）　有关权力机关、行政机关制定涉及企业重大权益的地方性法规、规章以及其他规范性文件时，应当通过召开听证会、论证会等形式听取企业联合会等有关社会团体和企业的意见和建议，对合理意见和建议应当予以采纳。
同句分段核对义务与义务
-/
def check_369c706ad985_8 : Rule :=
  ⟨⟨"有关权力机关、行政机关制定涉及企业重大权益的地方性法规、规章以及其他规范性文件时，", .duty, "通过召开听证会、论证会等形式听取企业联合会等有关社会团体和企业的意见和建议"⟩, ⟨"对合理意见和建议", .duty, "予以采纳"⟩⟩
theorem rule_369c706ad985_8 (a b : Evidence) :
    review check_369c706ad985_8 a b =
      (interpret check_369c706ad985_8.first.mode .yes, interpret check_369c706ad985_8.second.mode .yes) ↔
      (a.applies check_369c706ad985_8.first = .yes ∧ a.occurrence check_369c706ad985_8.first = .yes) ∧
      (b.applies check_369c706ad985_8.second = .yes ∧ b.occurrence check_369c706ad985_8.second = .yes) :=
  review_iff check_369c706ad985_8 a b
example : tests check_369c706ad985_8 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第三十五条（节选）　市场主体依法享有获取政府信息的权利，并有权咨询有关情况以及查阅、复制有关资料，政府有关部门应当依法提供免费查询服务。
同句分段核对权利与义务
-/
def check_6c39065599ce_35 : Rule :=
  ⟨⟨"市场主体依法享有获取政府信息的权利，并", .right, "咨询有关情况以及查阅、复制有关资料"⟩, ⟨"政府有关部门", .duty, "依法提供免费查询服务"⟩⟩
theorem rule_6c39065599ce_35 (a b : Evidence) :
    review check_6c39065599ce_35 a b =
      (interpret check_6c39065599ce_35.first.mode .yes, interpret check_6c39065599ce_35.second.mode .yes) ↔
      (a.applies check_6c39065599ce_35.first = .yes ∧ a.occurrence check_6c39065599ce_35.first = .yes) ∧
      (b.applies check_6c39065599ce_35.second = .yes ∧ b.occurrence check_6c39065599ce_35.second = .yes) :=
  review_iff check_6c39065599ce_35 a b
example : tests check_6c39065599ce_35 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第二十条（节选）　华侨在本省从事专业技术工作，可以凭本人有效护照参加专业技术资格考试和职称评审，其在境外从事专业技术工作的经历、学术成果和贡献可以作为评定参考。
同句分段核对可选行为与可选行为
-/
def check_bd37acf5fbc1_20 : Rule :=
  ⟨⟨"华侨在本省从事专业技术工作，", .option, "凭本人有效护照参加专业技术资格考试和职称评审"⟩, ⟨"其在境外从事专业技术工作的经历、学术成果和贡献", .option, "作为评定参考"⟩⟩
theorem rule_bd37acf5fbc1_20 (a b : Evidence) :
    review check_bd37acf5fbc1_20 a b =
      (interpret check_bd37acf5fbc1_20.first.mode .yes, interpret check_bd37acf5fbc1_20.second.mode .yes) ↔
      (a.applies check_bd37acf5fbc1_20.first = .yes ∧ a.occurrence check_bd37acf5fbc1_20.first = .yes) ∧
      (b.applies check_bd37acf5fbc1_20.second = .yes ∧ b.occurrence check_bd37acf5fbc1_20.second = .yes) :=
  review_iff check_bd37acf5fbc1_20 a b
example : tests check_bd37acf5fbc1_20 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第四十四条（节选）　人身安全保护令应当以书面形式直接送达、邮寄送达或者委托送达，拒绝签收的可以留置送达。
同句分段核对义务与可选行为
-/
def check_056e36bc6b07_44 : Rule :=
  ⟨⟨"人身安全保护令", .duty, "以书面形式直接送达、邮寄送达或者委托送达"⟩, ⟨"拒绝签收的", .option, "留置送达"⟩⟩
theorem rule_056e36bc6b07_44 (a b : Evidence) :
    review check_056e36bc6b07_44 a b =
      (interpret check_056e36bc6b07_44.first.mode .yes, interpret check_056e36bc6b07_44.second.mode .yes) ↔
      (a.applies check_056e36bc6b07_44.first = .yes ∧ a.occurrence check_056e36bc6b07_44.first = .yes) ∧
      (b.applies check_056e36bc6b07_44.second = .yes ∧ b.occurrence check_056e36bc6b07_44.second = .yes) :=
  review_iff check_056e36bc6b07_44 a b
example : tests check_056e36bc6b07_44 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第三十条（节选）　归侨、侨眷确有经济困难的，当地法律援助机构应当依法为其提供法律援助，各级归国华侨联合会应当给予支持和帮助。
同句分段核对义务与义务
-/
def check_91da483a32ec_30 : Rule :=
  ⟨⟨"归侨、侨眷确有经济困难的，当地法律援助机构", .duty, "依法为其提供法律援助"⟩, ⟨"各级归国华侨联合会", .duty, "给予支持和帮助"⟩⟩
theorem rule_91da483a32ec_30 (a b : Evidence) :
    review check_91da483a32ec_30 a b =
      (interpret check_91da483a32ec_30.first.mode .yes, interpret check_91da483a32ec_30.second.mode .yes) ↔
      (a.applies check_91da483a32ec_30.first = .yes ∧ a.occurrence check_91da483a32ec_30.first = .yes) ∧
      (b.applies check_91da483a32ec_30.second = .yes ∧ b.occurrence check_91da483a32ec_30.second = .yes) :=
  review_iff check_91da483a32ec_30 a b
example : tests check_91da483a32ec_30 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文节选
第十八条（节选）　发生海事、渔事纠纷或者其他纠纷，各方应当协商解决或者报告有关部门依法处理，任何一方不得扣押他方人员、船舶或者其他财物。
同句分段核对义务与禁止
-/
def check_a3551adf0959_18 : Rule :=
  ⟨⟨"发生海事、渔事纠纷或者其他纠纷，各方", .duty, "协商解决或者报告有关部门依法处理"⟩, ⟨"任何一方", .ban, "扣押他方人员、船舶或者其他财物"⟩⟩
theorem rule_a3551adf0959_18 (a b : Evidence) :
    review check_a3551adf0959_18 a b =
      (interpret check_a3551adf0959_18.first.mode .yes, interpret check_a3551adf0959_18.second.mode .yes) ↔
      (a.applies check_a3551adf0959_18.first = .yes ∧ a.occurrence check_a3551adf0959_18.first = .yes) ∧
      (b.applies check_a3551adf0959_18.second = .yes ∧ b.occurrence check_a3551adf0959_18.second = .yes) :=
  review_iff check_a3551adf0959_18 a b
example : tests check_a3551adf0959_18 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第二十五条（节选）　基础测绘项目形成的测绘成果，测绘单位应当自项目完成之日起三个月内向省自然资源主管部门汇交测绘成果副本；非基础测绘项目形成的测绘成果，项目出资人应当自项目完成之日起三个月内向省自然资源主管部门汇交测绘成果目录。
同句分段核对义务与义务
-/
def check_c01ec17fe3ce_25 : Rule :=
  ⟨⟨"基础测绘项目形成的测绘成果，测绘单位", .duty, "自项目完成之日起三个月内向省自然资源主管部门汇交测绘成果副本"⟩, ⟨"非基础测绘项目形成的测绘成果，项目出资人", .duty, "自项目完成之日起三个月内向省自然资源主管部门汇交测绘成果目录"⟩⟩
theorem rule_c01ec17fe3ce_25 (a b : Evidence) :
    review check_c01ec17fe3ce_25 a b =
      (interpret check_c01ec17fe3ce_25.first.mode .yes, interpret check_c01ec17fe3ce_25.second.mode .yes) ↔
      (a.applies check_c01ec17fe3ce_25.first = .yes ∧ a.occurrence check_c01ec17fe3ce_25.first = .yes) ∧
      (b.applies check_c01ec17fe3ce_25.second = .yes ∧ b.occurrence check_c01ec17fe3ce_25.second = .yes) :=
  review_iff check_c01ec17fe3ce_25 a b
example : tests check_c01ec17fe3ce_25 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第八条（节选）　消费者有权知悉其购买、使用商品或者接受服务的真实情况，有权要求经营者依法提供必要的信息资料。
同句分段核对权利与权利
-/
def check_4ff885f9e29d_8 : Rule :=
  ⟨⟨"消费者", .right, "知悉其购买、使用商品或者接受服务的真实情况"⟩, ⟨"", .right, "要求经营者依法提供必要的信息资料"⟩⟩
theorem rule_4ff885f9e29d_8 (a b : Evidence) :
    review check_4ff885f9e29d_8 a b =
      (interpret check_4ff885f9e29d_8.first.mode .yes, interpret check_4ff885f9e29d_8.second.mode .yes) ↔
      (a.applies check_4ff885f9e29d_8.first = .yes ∧ a.occurrence check_4ff885f9e29d_8.first = .yes) ∧
      (b.applies check_4ff885f9e29d_8.second = .yes ∧ b.occurrence check_4ff885f9e29d_8.second = .yes) :=
  review_iff check_4ff885f9e29d_8 a b
example : tests check_4ff885f9e29d_8 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第十一条（节选）　消费者人格尊严和民族风俗习惯应当得到尊重，个人信息应当依法得到保护。
同句分段核对义务与义务
-/
def check_4ff885f9e29d_11 : Rule :=
  ⟨⟨"消费者人格尊严和民族风俗习惯", .duty, "得到尊重"⟩, ⟨"个人信息", .duty, "依法得到保护"⟩⟩
theorem rule_4ff885f9e29d_11 (a b : Evidence) :
    review check_4ff885f9e29d_11 a b =
      (interpret check_4ff885f9e29d_11.first.mode .yes, interpret check_4ff885f9e29d_11.second.mode .yes) ↔
      (a.applies check_4ff885f9e29d_11.first = .yes ∧ a.occurrence check_4ff885f9e29d_11.first = .yes) ∧
      (b.applies check_4ff885f9e29d_11.second = .yes ∧ b.occurrence check_4ff885f9e29d_11.second = .yes) :=
  review_iff check_4ff885f9e29d_11 a b
example : tests check_4ff885f9e29d_11 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第二十五条（节选）　因外力因素导致树木倾倒、倾斜危及架空电力线路安全的，电力设施产权人可以依法先行修剪或者砍伐，砍伐后应当及时通知树木所有人或者管理人，并及时告知林业、园林绿化等部门。
同句分段核对可选行为与义务
-/
def check_eb386d22c9e8_25 : Rule :=
  ⟨⟨"因外力因素导致树木倾倒、倾斜危及架空电力线路安全的，电力设施产权人", .option, "依法先行修剪或者砍伐"⟩, ⟨"砍伐后", .duty, "及时通知树木所有人或者管理人，并及时告知林业、园林绿化等部门"⟩⟩
theorem rule_eb386d22c9e8_25 (a b : Evidence) :
    review check_eb386d22c9e8_25 a b =
      (interpret check_eb386d22c9e8_25.first.mode .yes, interpret check_eb386d22c9e8_25.second.mode .yes) ↔
      (a.applies check_eb386d22c9e8_25.first = .yes ∧ a.occurrence check_eb386d22c9e8_25.first = .yes) ∧
      (b.applies check_eb386d22c9e8_25.second = .yes ∧ b.occurrence check_eb386d22c9e8_25.second = .yes) :=
  review_iff check_eb386d22c9e8_25 a b
example : tests check_eb386d22c9e8_25 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第三十一条（节选）　展会主办单位或者承办单位应当在展会举办期间依法保护知识产权，加强对参展方和参展项目知识产权状况的审查，并可以通过与参展方签订知识产权保护协议的方式明确双方权利义务。
同句分段核对义务与可选行为
-/
def check_b7e696fad17c_31 : Rule :=
  ⟨⟨"展会主办单位或者承办单位", .duty, "在展会举办期间依法保护知识产权，加强对参展方和参展项目知识产权状况的审查"⟩, ⟨"并", .option, "通过与参展方签订知识产权保护协议的方式明确双方权利义务"⟩⟩
theorem rule_b7e696fad17c_31 (a b : Evidence) :
    review check_b7e696fad17c_31 a b =
      (interpret check_b7e696fad17c_31.first.mode .yes, interpret check_b7e696fad17c_31.second.mode .yes) ↔
      (a.applies check_b7e696fad17c_31.first = .yes ∧ a.occurrence check_b7e696fad17c_31.first = .yes) ∧
      (b.applies check_b7e696fad17c_31.second = .yes ∧ b.occurrence check_b7e696fad17c_31.second = .yes) :=
  review_iff check_b7e696fad17c_31 a b
example : tests check_b7e696fad17c_31 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第二十九条（节选）　高新技术企业应当持续增加技术研究开发资金的投入，其投入的比例应当达到年销售额的百分之五以上。
同句分段核对义务与义务
-/
def check_320154dd1bad_29 : Rule :=
  ⟨⟨"高新技术企业", .duty, "持续增加技术研究开发资金的投入"⟩, ⟨"其投入的比例", .duty, "达到年销售额的百分之五以上"⟩⟩
theorem rule_320154dd1bad_29 (a b : Evidence) :
    review check_320154dd1bad_29 a b =
      (interpret check_320154dd1bad_29.first.mode .yes, interpret check_320154dd1bad_29.second.mode .yes) ↔
      (a.applies check_320154dd1bad_29.first = .yes ∧ a.occurrence check_320154dd1bad_29.first = .yes) ∧
      (b.applies check_320154dd1bad_29.second = .yes ∧ b.occurrence check_320154dd1bad_29.second = .yes) :=
  review_iff check_320154dd1bad_29 a b
example : tests check_320154dd1bad_29 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
