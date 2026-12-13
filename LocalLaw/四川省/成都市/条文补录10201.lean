import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第三十条（节选）　违反本条例第十三条规定，提供制假生产技术的，知道或者应当知道属于本条例禁止生产、销售的产品而为其提供运输、保管、仓储、场所、资金、物品等便利条件的，没收全部违法收入，并处违法收入50%以上3倍以下的罚款。
同版引条前件
-/
def check_6c9af649edd1_30 : Rule :=
  ⟨⟨"6c9af649edd1", 13, 0, 0⟩, "提供制假生产技术的，知道或者应当知道属于本条例禁止生产、销售的产品而为其提供运输、保管、仓储、场所、资金、物品等便利条件的，没收全部违法收入，并处违法收入50%以上3倍以下的罚款"⟩
theorem rule_6c9af649edd1_30 (e : Evidence) :
    review check_6c9af649edd1_30 e = .triggerMatched ↔
      e.basis = check_6c9af649edd1_30.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_6c9af649edd1_30.remainder = .yes :=
  trigger_iff check_6c9af649edd1_30 e
example : tests check_6c9af649edd1_30 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第三十八条（节选）　违反本条例第二十六条规定，自然人转租他人住房开展住房租赁经营业务，经营规模达到国家规定标准但未按规定进行市场主体登记的，由市场监管部门依照相关法律、法规规定处理。
同版引条前件
-/
def check_5fd4f1b8ea7f_38 : Rule :=
  ⟨⟨"5fd4f1b8ea7f", 26, 0, 0⟩, "自然人转租他人住房开展住房租赁经营业务，经营规模达到国家规定标准但未按规定进行市场主体登记的，由市场监管部门依照相关法律、法规规定处理"⟩
theorem rule_5fd4f1b8ea7f_38 (e : Evidence) :
    review check_5fd4f1b8ea7f_38 e = .triggerMatched ↔
      e.basis = check_5fd4f1b8ea7f_38.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_5fd4f1b8ea7f_38.remainder = .yes :=
  trigger_iff check_5fd4f1b8ea7f_38 e
example : tests check_5fd4f1b8ea7f_38 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文节选
第三十三条（节选）　违反本条例第十六条规定，公开宣传、使用未经批准的地名的，由民政部门责令停止使用、限期改正。
同版引条前件
-/
def check_9d4a7a2729ee_33 : Rule :=
  ⟨⟨"9d4a7a2729ee", 16, 0, 0⟩, "公开宣传、使用未经批准的地名的，由民政部门责令停止使用、限期改正"⟩
theorem rule_9d4a7a2729ee_33 (e : Evidence) :
    review check_9d4a7a2729ee_33 e = .triggerMatched ↔
      e.basis = check_9d4a7a2729ee_33.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_9d4a7a2729ee_33.remainder = .yes :=
  trigger_iff check_9d4a7a2729ee_33 e
example : tests check_9d4a7a2729ee_33 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第三十八条（节选）　违反本条例第十九条规定的，妇女可以依法申请仲裁或者向人民法院提起诉讼。
同版引条前件
-/
def check_02a158a1f9fd_38 : Rule :=
  ⟨⟨"02a158a1f9fd", 19, 0, 0⟩, "妇女可以依法申请仲裁或者向人民法院提起诉讼"⟩
theorem rule_02a158a1f9fd_38 (e : Evidence) :
    review check_02a158a1f9fd_38 e = .triggerMatched ↔
      e.basis = check_02a158a1f9fd_38.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_02a158a1f9fd_38.remainder = .yes :=
  trigger_iff check_02a158a1f9fd_38 e
example : tests check_02a158a1f9fd_38 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第五十四条（节选）　违反本条例第三十五条规定，拒不委托实施房屋安全鉴定且危及公共安全的，由房屋使用安全管理部门责令其限期改正。
同版引条前件
-/
def check_fdf4e9e1e583_54 : Rule :=
  ⟨⟨"fdf4e9e1e583", 35, 0, 0⟩, "拒不委托实施房屋安全鉴定且危及公共安全的，由房屋使用安全管理部门责令其限期改正"⟩
theorem rule_fdf4e9e1e583_54 (e : Evidence) :
    review check_fdf4e9e1e583_54 e = .triggerMatched ↔
      e.basis = check_fdf4e9e1e583_54.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_fdf4e9e1e583_54.remainder = .yes :=
  trigger_iff check_fdf4e9e1e583_54 e
example : tests check_fdf4e9e1e583_54 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文节选
第三十三条（节选）　违反本条例第九条规定，考古发掘单位未经批准进行考古勘探、发掘的，由市文物主管部门责令停止勘探、发掘。
同版引条前件
-/
def check_188a14e6b874_33 : Rule :=
  ⟨⟨"188a14e6b874", 9, 0, 0⟩, "考古发掘单位未经批准进行考古勘探、发掘的，由市文物主管部门责令停止勘探、发掘"⟩
theorem rule_188a14e6b874_33 (e : Evidence) :
    review check_188a14e6b874_33 e = .triggerMatched ↔
      e.basis = check_188a14e6b874_33.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_188a14e6b874_33.remainder = .yes :=
  trigger_iff check_188a14e6b874_33 e
example : tests check_188a14e6b874_33 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第四十六条（节选）　违反本条例第四十三条规定，市和区（市）县人民政府及其相关部门、街道办事处和镇人民政府涉及应当依法及时向居民公开而不公开的，按照《中华人民共和国政府信息公开条例》依法处理。
同版引条前件
-/
def check_67152250d4cb_46 : Rule :=
  ⟨⟨"67152250d4cb", 43, 0, 0⟩, "市和区（市）县人民政府及其相关部门、街道办事处和镇人民政府涉及应当依法及时向居民公开而不公开的，按照《中华人民共和国政府信息公开条例》依法处理"⟩
theorem rule_67152250d4cb_46 (e : Evidence) :
    review check_67152250d4cb_46 e = .triggerMatched ↔
      e.basis = check_67152250d4cb_46.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_67152250d4cb_46.remainder = .yes :=
  trigger_iff check_67152250d4cb_46 e
example : tests check_67152250d4cb_46 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第四十九条（节选）　违反本条例第十八条第一款规定，施工图审查机构对不符合绿色建筑执行要求的施工图设计文件出具审查合格书的，处三万元罚款。
同版引款前件
-/
def check_f0914e60044f_49 : Rule :=
  ⟨⟨"f0914e60044f", 18, 1, 0⟩, "施工图审查机构对不符合绿色建筑执行要求的施工图设计文件出具审查合格书的，处三万元罚款"⟩
theorem rule_f0914e60044f_49 (e : Evidence) :
    review check_f0914e60044f_49 e = .triggerMatched ↔
      e.basis = check_f0914e60044f_49.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f0914e60044f_49.remainder = .yes :=
  trigger_iff check_f0914e60044f_49 e
example : tests check_f0914e60044f_49 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文节选
第三十五条（节选）　违反本条例第十九条规定，擅自开采地下水或者自建设施取水的，按照有关法律、法规处罚。
同版引条前件
-/
def check_62f076ed3d17_35 : Rule :=
  ⟨⟨"62f076ed3d17", 19, 0, 0⟩, "擅自开采地下水或者自建设施取水的，按照有关法律、法规处罚"⟩
theorem rule_62f076ed3d17_35 (e : Evidence) :
    review check_62f076ed3d17_35 e = .triggerMatched ↔
      e.basis = check_62f076ed3d17_35.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_62f076ed3d17_35.remainder = .yes :=
  trigger_iff check_62f076ed3d17_35 e
example : tests check_62f076ed3d17_35 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第四十四条（节选）　违反本条例第三十二条第三款规定，在无纳污能力的河道新设置排污口，未经批准设置生活污水处理和采用污染物总量加倍替代的减排项目的，按照《中华人民共和国生态环境法典》的规定处理。
同版引款前件
-/
def check_54ccddac04ca_44 : Rule :=
  ⟨⟨"54ccddac04ca", 32, 3, 0⟩, "在无纳污能力的河道新设置排污口，未经批准设置生活污水处理和采用污染物总量加倍替代的减排项目的，按照《中华人民共和国生态环境法典》的规定处理"⟩
theorem rule_54ccddac04ca_44 (e : Evidence) :
    review check_54ccddac04ca_44 e = .triggerMatched ↔
      e.basis = check_54ccddac04ca_44.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_54ccddac04ca_44.remainder = .yes :=
  trigger_iff check_54ccddac04ca_44 e
example : tests check_54ccddac04ca_44 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第三十四条（节选）　违反本条例第十条规定，从事经营性加装、改装非机动车或者销售加装、改装非机动车的，由市场监管部门处销售产品（包括已售出和未售出的产品）货值金额等值以上三倍以下罚款。
同版引条前件
-/
def check_096caa27ca8f_34 : Rule :=
  ⟨⟨"096caa27ca8f", 10, 0, 0⟩, "从事经营性加装、改装非机动车或者销售加装、改装非机动车的，由市场监管部门处销售产品（包括已售出和未售出的产品）货值金额等值以上三倍以下罚款"⟩
theorem rule_096caa27ca8f_34 (e : Evidence) :
    review check_096caa27ca8f_34 e = .triggerMatched ↔
      e.basis = check_096caa27ca8f_34.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_096caa27ca8f_34.remainder = .yes :=
  trigger_iff check_096caa27ca8f_34 e
example : tests check_096caa27ca8f_34 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
