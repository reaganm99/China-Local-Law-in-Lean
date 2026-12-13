import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第二十六条（节选）　对拒不执行，擅自将产品出厂、销售的，由市场监督管理部门按照职权处以出厂、销售产品的价款一倍以上三倍以下罚款。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_b689571f0aea_26 : Rule :=
  ⟨"对拒不执行，擅自将产品出厂、销售的", "由市场监督管理部门按照职权处以出厂、销售产品的价款一倍以上三倍以下罚款", .assignment⟩
theorem rule_b689571f0aea_26 (e : Evidence) :
    applyRule check_b689571f0aea_26 e = result check_b689571f0aea_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b689571f0aea_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b689571f0aea_26.response = .yes :=
  triggered_iff check_b689571f0aea_26 e
example : tests check_b689571f0aea_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
原文节选
第十一条（节选）　任职机构名称改变、机构合并后，需经常委会任命的，由提请人提请常委会重新任命。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_5b669e38535e_11 : Rule :=
  ⟨"任职机构名称改变、机构合并后，需经常委会任命的", "由提请人提请常委会重新任命", .assignment⟩
theorem rule_5b669e38535e_11 (e : Evidence) :
    applyRule check_5b669e38535e_11 e = result check_5b669e38535e_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5b669e38535e_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5b669e38535e_11.response = .yes :=
  triggered_iff check_5b669e38535e_11 e
example : tests check_5b669e38535e_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第五十二条（节选）　没有违法所得的，可以处二万元以下罚款；
条件或办理时点对应的完整前件与可选分支
-/
def check_b794883fe0ab_52 : Rule :=
  ⟨"没有违法所得的", "可以处二万元以下罚款", .option⟩
theorem rule_b794883fe0ab_52 (e : Evidence) :
    applyRule check_b794883fe0ab_52 e = result check_b794883fe0ab_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b794883fe0ab_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b794883fe0ab_52.response = .yes :=
  triggered_iff check_b794883fe0ab_52 e
example : tests check_b794883fe0ab_52 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第十八条（节选）　不合格的，按照国家和自治区有关规定进行处理。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_3e6731c08208_18 : Rule :=
  ⟨"不合格的", "按照国家和自治区有关规定进行处理", .referral⟩
theorem rule_3e6731c08208_18 (e : Evidence) :
    applyRule check_3e6731c08208_18 e = result check_3e6731c08208_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3e6731c08208_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3e6731c08208_18.response = .yes :=
  triggered_iff check_3e6731c08208_18 e
example : tests check_3e6731c08208_18 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第二十九条（节选）　审查建议提起人对审查结论有异议，补充新的理由后再次提出书面审查建议的，经备案审查工作机构研究，认为确有必要重新审查的，依照本条例有关规定启动审查程序。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_e2d3e0481cbb_29 : Rule :=
  ⟨"审查建议提起人对审查结论有异议，补充新的理由后再次提出书面审查建议的，经备案审查工作机构研究，认为确有必要重新审查的", "依照本条例有关规定启动审查程序", .referral⟩
theorem rule_e2d3e0481cbb_29 (e : Evidence) :
    applyRule check_e2d3e0481cbb_29 e = result check_e2d3e0481cbb_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e2d3e0481cbb_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e2d3e0481cbb_29.response = .yes :=
  triggered_iff check_e2d3e0481cbb_29 e
example : tests check_e2d3e0481cbb_29 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第五十九条（节选）　违反本条例第四十条第二款规定，产生危险废物的单位贮存具有易燃性或者反应性的危险废物超过一年的，由设区的市级以上人民政府生态环境主管部门责令改正，处十万元以上五十万元以下罚款。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_1bb91f5e4999_59 : Rule :=
  ⟨"违反本条例第四十条第二款规定，产生危险废物的单位贮存具有易燃性或者反应性的危险废物超过一年的", "由设区的市级以上人民政府生态环境主管部门责令改正，处十万元以上五十万元以下罚款", .assignment⟩
theorem rule_1bb91f5e4999_59 (e : Evidence) :
    applyRule check_1bb91f5e4999_59 e = result check_1bb91f5e4999_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1bb91f5e4999_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1bb91f5e4999_59.response = .yes :=
  triggered_iff check_1bb91f5e4999_59 e
example : tests check_1bb91f5e4999_59 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第五十七条（节选）　国家综合性消防救援队、专职消防队、志愿消防队在执行火灾扑救和应急救援任务时，可以对占用消防车通道并影响消防车通行的障碍物予以清理。
条件或办理时点对应的完整前件与可选分支
-/
def check_c72ecc48ed37_57 : Rule :=
  ⟨"国家综合性消防救援队、专职消防队、志愿消防队在执行火灾扑救和应急救援任务时", "可以对占用消防车通道并影响消防车通行的障碍物予以清理", .option⟩
theorem rule_c72ecc48ed37_57 (e : Evidence) :
    applyRule check_c72ecc48ed37_57 e = result check_c72ecc48ed37_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c72ecc48ed37_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c72ecc48ed37_57.response = .yes :=
  triggered_iff check_c72ecc48ed37_57 e
example : tests check_c72ecc48ed37_57 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第二十一条（节选）　构成违反治安管理行为的，由公安机关依法给予治安管理处罚；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_869e5ca53212_21 : Rule :=
  ⟨"构成违反治安管理行为的", "由公安机关依法给予治安管理处罚", .assignment⟩
theorem rule_869e5ca53212_21 (e : Evidence) :
    applyRule check_869e5ca53212_21 e = result check_869e5ca53212_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_869e5ca53212_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_869e5ca53212_21.response = .yes :=
  triggered_iff check_869e5ca53212_21 e
example : tests check_869e5ca53212_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294
原文节选
第二十二条（节选）　对自然保护区造成破坏的，可以处以三百元以上一万元以下的罚款。
条件或办理时点对应的完整前件与可选分支
-/
def check_ad12079c27ff_22 : Rule :=
  ⟨"对自然保护区造成破坏的", "可以处以三百元以上一万元以下的罚款", .option⟩
theorem rule_ad12079c27ff_22 (e : Evidence) :
    applyRule check_ad12079c27ff_22 e = result check_ad12079c27ff_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ad12079c27ff_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ad12079c27ff_22.response = .yes :=
  triggered_iff check_ad12079c27ff_22 e
example : tests check_ad12079c27ff_22 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第三十五条（节选）　情节严重的，可以处一千元以上二万元以下的罚款。
条件或办理时点对应的完整前件与可选分支
-/
def check_43bbf5a33ccd_35 : Rule :=
  ⟨"情节严重的", "可以处一千元以上二万元以下的罚款", .option⟩
theorem rule_43bbf5a33ccd_35 (e : Evidence) :
    applyRule check_43bbf5a33ccd_35 e = result check_43bbf5a33ccd_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_43bbf5a33ccd_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_43bbf5a33ccd_35.response = .yes :=
  triggered_iff check_43bbf5a33ccd_35 e
example : tests check_43bbf5a33ccd_35 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第三十六条（节选）　情节严重的，可以并处一千元以上二万元以下的罚款；
条件或办理时点对应的完整前件与可选分支
-/
def check_43bbf5a33ccd_36 : Rule :=
  ⟨"情节严重的", "可以并处一千元以上二万元以下的罚款", .option⟩
theorem rule_43bbf5a33ccd_36 (e : Evidence) :
    applyRule check_43bbf5a33ccd_36 e = result check_43bbf5a33ccd_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_43bbf5a33ccd_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_43bbf5a33ccd_36.response = .yes :=
  triggered_iff check_43bbf5a33ccd_36 e
example : tests check_43bbf5a33ccd_36 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第三十一条（节选）　协商不成的，由共同的上一级人民政府指定管辖。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_ef0837f3a3ad_31 : Rule :=
  ⟨"协商不成的", "由共同的上一级人民政府指定管辖", .assignment⟩
theorem rule_ef0837f3a3ad_31 (e : Evidence) :
    applyRule check_ef0837f3a3ad_31 e = result check_ef0837f3a3ad_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ef0837f3a3ad_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ef0837f3a3ad_31.response = .yes :=
  triggered_iff check_ef0837f3a3ad_31 e
example : tests check_ef0837f3a3ad_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第十五条（节选）　发生赤潮、风暴潮、海浪、海啸等突发性海洋自然灾害和重大海洋环境污染事故时，沿海县级以上人民政府应当及时启动应急预案,尽快通报可能受到危害的相关单位和个人，采取有效措施，做好防灾减灾和污染事故处理工作，消除或者减轻危害，并按照有关规定及时发布有关突发性海洋自然灾害和重大海洋环境污染事故事态发展和应急处置工作的信息。
条件或办理时点对应的完整前件与应办分支
-/
def check_14f0bb271a82_15 : Rule :=
  ⟨"发生赤潮、风暴潮、海浪、海啸等突发性海洋自然灾害和重大海洋环境污染事故时", "沿海县级以上人民政府应当及时启动应急预案,尽快通报可能受到危害的相关单位和个人，采取有效措施，做好防灾减灾和污染事故处理工作，消除或者减轻危害，并按照有关规定及时发布有关突发性海洋自然灾害和重大海洋环境污染事故事态发展和应急处置工作的信息", .duty⟩
theorem rule_14f0bb271a82_15 (e : Evidence) :
    applyRule check_14f0bb271a82_15 e = result check_14f0bb271a82_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_14f0bb271a82_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_14f0bb271a82_15.response = .yes :=
  triggered_iff check_14f0bb271a82_15 e
example : tests check_14f0bb271a82_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第七十一条（节选）　违反本条例第三十四条规定，在漓江干流、支流、水库使用不符合国家规定防污条件的运载工具，运载油类以及其他有毒有害物品的，由海事管理机构、县级以上渔业行政主管部门按照管理权限，处二千元以上二万元以下罚款。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_7f50d9566151_71 : Rule :=
  ⟨"违反本条例第三十四条规定，在漓江干流、支流、水库使用不符合国家规定防污条件的运载工具，运载油类以及其他有毒有害物品的", "由海事管理机构、县级以上渔业行政主管部门按照管理权限，处二千元以上二万元以下罚款", .assignment⟩
theorem rule_7f50d9566151_71 (e : Evidence) :
    applyRule check_7f50d9566151_71 e = result check_7f50d9566151_71.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7f50d9566151_71.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7f50d9566151_71.response = .yes :=
  triggered_iff check_7f50d9566151_71 e
example : tests check_7f50d9566151_71 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第二十七条（节选）　发现特种行业经营活动有违法情形的，应当及时通报或者移交相关主管部门处理。
条件或办理时点对应的完整前件与应办分支
-/
def check_a57812cb04a6_27 : Rule :=
  ⟨"发现特种行业经营活动有违法情形的", "应当及时通报或者移交相关主管部门处理", .duty⟩
theorem rule_a57812cb04a6_27 (e : Evidence) :
    applyRule check_a57812cb04a6_27 e = result check_a57812cb04a6_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a57812cb04a6_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a57812cb04a6_27.response = .yes :=
  triggered_iff check_a57812cb04a6_27 e
example : tests check_a57812cb04a6_27 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第十二条（节选）　单位和个人通过捐赠、设立帮扶项目、创办服务机构、提供服务等方式参与禁毒工作的，按照有关规定享受税收优惠等政策。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_fc4f32a08667_12 : Rule :=
  ⟨"单位和个人通过捐赠、设立帮扶项目、创办服务机构、提供服务等方式参与禁毒工作的", "按照有关规定享受税收优惠等政策", .referral⟩
theorem rule_fc4f32a08667_12 (e : Evidence) :
    applyRule check_fc4f32a08667_12 e = result check_fc4f32a08667_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fc4f32a08667_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fc4f32a08667_12.response = .yes :=
  triggered_iff check_fc4f32a08667_12 e
example : tests check_fc4f32a08667_12 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第三十四条（节选）　发现涉毒违法犯罪活动的，应当立即停止传播，保存有关记录，报告公安机关并配合调查。
条件或办理时点对应的完整前件与应办分支
-/
def check_fc4f32a08667_34 : Rule :=
  ⟨"发现涉毒违法犯罪活动的", "应当立即停止传播，保存有关记录，报告公安机关并配合调查", .duty⟩
theorem rule_fc4f32a08667_34 (e : Evidence) :
    applyRule check_fc4f32a08667_34 e = result check_fc4f32a08667_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fc4f32a08667_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fc4f32a08667_34.response = .yes :=
  triggered_iff check_fc4f32a08667_34 e
example : tests check_fc4f32a08667_34 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第五十四条（节选）　社区康复人员康复期满的，由社区戒毒（康复）工作小组作出评估报告，乡镇人民政府、街道办事处提出意见，执行地县级以上人民政府公安机关开具解除社区康复通知书送达本人及其家属，并在七日内通知社区康复执行地乡镇人民政府、街道办事处。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_fc4f32a08667_54 : Rule :=
  ⟨"社区康复人员康复期满的", "由社区戒毒（康复）工作小组作出评估报告，乡镇人民政府、街道办事处提出意见，执行地县级以上人民政府公安机关开具解除社区康复通知书送达本人及其家属，并在七日内通知社区康复执行地乡镇人民政府、街道办事处", .assignment⟩
theorem rule_fc4f32a08667_54 (e : Evidence) :
    applyRule check_fc4f32a08667_54 e = result check_fc4f32a08667_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fc4f32a08667_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fc4f32a08667_54.response = .yes :=
  triggered_iff check_fc4f32a08667_54 e
example : tests check_fc4f32a08667_54 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第六十七条（节选）　广播电视、电影、新闻出版、互联网信息服务提供者、文艺团体及相关单位，制作广播电视节目、举办文艺演出、播出、发布电影、电视剧、广播电视节目以及商业广告的，应当遵守国家对有吸毒等违法犯罪行为人员的限制性规定。
条件或办理时点对应的完整前件与应办分支
-/
def check_fc4f32a08667_67 : Rule :=
  ⟨"广播电视、电影、新闻出版、互联网信息服务提供者、文艺团体及相关单位，制作广播电视节目、举办文艺演出、播出、发布电影、电视剧、广播电视节目以及商业广告的", "应当遵守国家对有吸毒等违法犯罪行为人员的限制性规定", .duty⟩
theorem rule_fc4f32a08667_67 (e : Evidence) :
    applyRule check_fc4f32a08667_67 e = result check_fc4f32a08667_67.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fc4f32a08667_67.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fc4f32a08667_67.response = .yes :=
  triggered_iff check_fc4f32a08667_67 e
example : tests check_fc4f32a08667_67 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第二十二条（节选）　财政部门出具的调查、检查结论，能够满足审计、监察等监督检查机关履行职责需要的，该监督检查机关应当利用。
条件或办理时点对应的完整前件与应办分支
-/
def check_39c6fad0c7ba_22 : Rule :=
  ⟨"财政部门出具的调查、检查结论，能够满足审计、监察等监督检查机关履行职责需要的", "该监督检查机关应当利用", .duty⟩
theorem rule_39c6fad0c7ba_22 (e : Evidence) :
    applyRule check_39c6fad0c7ba_22 e = result check_39c6fad0c7ba_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_39c6fad0c7ba_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_39c6fad0c7ba_22.response = .yes :=
  triggered_iff check_39c6fad0c7ba_22 e
example : tests check_39c6fad0c7ba_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第七十六条（节选）　在道路两侧以及隔离带上种植树木、其他植物或者设置广告牌、管线等，遮挡路灯、交通信号灯、交通标志，妨碍安全视距的，由公安机关交通管理部门责令行为人排除妨碍；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_2ae4e0e4396f_76 : Rule :=
  ⟨"在道路两侧以及隔离带上种植树木、其他植物或者设置广告牌、管线等，遮挡路灯、交通信号灯、交通标志，妨碍安全视距的", "由公安机关交通管理部门责令行为人排除妨碍", .assignment⟩
theorem rule_2ae4e0e4396f_76 (e : Evidence) :
    applyRule check_2ae4e0e4396f_76 e = result check_2ae4e0e4396f_76.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2ae4e0e4396f_76.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2ae4e0e4396f_76.response = .yes :=
  triggered_iff check_2ae4e0e4396f_76 e
example : tests check_2ae4e0e4396f_76 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第三十四条（节选）　未按法律、法规规定进行备案，从事道路货物运输站场经营、机动车维修经营、驾驶员培训业务的，按照《中华人民共和国道路运输条例》的规定处罚；
条件或办理时点对应的完整前件与适用依据分支
-/
def check_80f6237fcd7d_34 : Rule :=
  ⟨"未按法律、法规规定进行备案，从事道路货物运输站场经营、机动车维修经营、驾驶员培训业务的", "按照《中华人民共和国道路运输条例》的规定处罚", .referral⟩
theorem rule_80f6237fcd7d_34 (e : Evidence) :
    applyRule check_80f6237fcd7d_34 e = result check_80f6237fcd7d_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_80f6237fcd7d_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_80f6237fcd7d_34.response = .yes :=
  triggered_iff check_80f6237fcd7d_34 e
example : tests check_80f6237fcd7d_34 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第二十四条（节选）　造成矿产资源严重破坏的，依照刑法有关规定对直接责任人员追究刑事责任。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_411729dea105_24 : Rule :=
  ⟨"造成矿产资源严重破坏的", "依照刑法有关规定对直接责任人员追究刑事责任", .referral⟩
theorem rule_411729dea105_24 (e : Evidence) :
    applyRule check_411729dea105_24 e = result check_411729dea105_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_411729dea105_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_411729dea105_24.response = .yes :=
  triggered_iff check_411729dea105_24 e
example : tests check_411729dea105_24 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第三十八条（节选）　造成食品安全事故的，还应当没收违法所得和违法生产经营的食品以及用于违法生产经营的工具、设备、原料等物品。
条件或办理时点对应的完整前件与应办分支
-/
def check_a5651f64cedf_38 : Rule :=
  ⟨"造成食品安全事故的", "还应当没收违法所得和违法生产经营的食品以及用于违法生产经营的工具、设备、原料等物品", .duty⟩
theorem rule_a5651f64cedf_38 (e : Evidence) :
    applyRule check_a5651f64cedf_38 e = result check_a5651f64cedf_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a5651f64cedf_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a5651f64cedf_38.response = .yes :=
  triggered_iff check_a5651f64cedf_38 e
example : tests check_a5651f64cedf_38 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
