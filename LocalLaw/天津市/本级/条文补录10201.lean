import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文节选
第二十条（节选）　违反本条例第八条规定的，销售者售出的产品不符合有关产品质量标准或者合同约定的质量要求，拒绝承担产品包退、赔偿损失责任的，责令改正。
同版引条前件
-/
def check_c412e2e5f2d1_20 : Rule :=
  ⟨⟨"c412e2e5f2d1", 8, 0, 0⟩, "销售者售出的产品不符合有关产品质量标准或者合同约定的质量要求，拒绝承担产品包退、赔偿损失责任的，责令改正"⟩
theorem rule_c412e2e5f2d1_20 (e : Evidence) :
    review check_c412e2e5f2d1_20 e = .triggerMatched ↔
      e.basis = check_c412e2e5f2d1_20.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c412e2e5f2d1_20.remainder = .yes :=
  trigger_iff check_c412e2e5f2d1_20 e
example : tests check_c412e2e5f2d1_20 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第三十条（节选）　违反本条例第十五条第一款规定，未经批准擅自占用公园用地或者将公园用地改作他用的，由城市管理综合行政执法部门责令退还用地、限期恢复原状，并按照侵占面积每平方米处五百元罚款。
同版引款前件
-/
def check_f36e820925ef_30 : Rule :=
  ⟨⟨"f36e820925ef", 15, 1, 0⟩, "未经批准擅自占用公园用地或者将公园用地改作他用的，由城市管理综合行政执法部门责令退还用地、限期恢复原状，并按照侵占面积每平方米处五百元罚款"⟩
theorem rule_f36e820925ef_30 (e : Evidence) :
    review check_f36e820925ef_30 e = .triggerMatched ↔
      e.basis = check_f36e820925ef_30.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f36e820925ef_30.remainder = .yes :=
  trigger_iff check_f36e820925ef_30 e
example : tests check_f36e820925ef_30 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《天津市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09
原文节选
第二十三条（节选）　违反本条例第八条第二款规定，在集体资产所有权争议解决期间，当事人擅自改变集体资产权属的，由乡、镇人民政府或者集体资产管理工作行政主管部门责令停止违法行为，恢复原状。
同版引款前件
-/
def check_3983896a840e_23 : Rule :=
  ⟨⟨"3983896a840e", 8, 2, 0⟩, "在集体资产所有权争议解决期间，当事人擅自改变集体资产权属的，由乡、镇人民政府或者集体资产管理工作行政主管部门责令停止违法行为，恢复原状"⟩
theorem rule_3983896a840e_23 (e : Evidence) :
    review check_3983896a840e_23 e = .triggerMatched ↔
      e.basis = check_3983896a840e_23.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_3983896a840e_23.remainder = .yes :=
  trigger_iff check_3983896a840e_23 e
example : tests check_3983896a840e_23 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第三十一条（节选）　违反本条例第二十二条第（三）项规定的，由环境保护行政主管部门依照环境保护的有关法律、法规予以处罚。
同版引项前件
-/
def check_b05ff8383ac8_31 : Rule :=
  ⟨⟨"b05ff8383ac8", 22, 0, 3⟩, "由环境保护行政主管部门依照环境保护的有关法律、法规予以处罚"⟩
theorem rule_b05ff8383ac8_31 (e : Evidence) :
    review check_b05ff8383ac8_31 e = .triggerMatched ↔
      e.basis = check_b05ff8383ac8_31.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_b05ff8383ac8_31.remainder = .yes :=
  trigger_iff check_b05ff8383ac8_31 e
example : tests check_b05ff8383ac8_31 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文节选
第二十一条（节选）　违反本办法第七条规定的，由监督检查部门依照《中华人民共和国商标法》的规定处罚。
同版引条前件
-/
def check_c0eb69eaf61a_21 : Rule :=
  ⟨⟨"c0eb69eaf61a", 7, 0, 0⟩, "由监督检查部门依照《中华人民共和国商标法》的规定处罚"⟩
theorem rule_c0eb69eaf61a_21 (e : Evidence) :
    review check_c0eb69eaf61a_21 e = .triggerMatched ↔
      e.basis = check_c0eb69eaf61a_21.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c0eb69eaf61a_21.remainder = .yes :=
  trigger_iff check_c0eb69eaf61a_21 e
example : tests check_c0eb69eaf61a_21 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第七十二条（节选）　违反本条例第二十条规定，环境影响评价文件未经批准或者备案，擅自开工建设的，由生态环境主管部门依照环境影响评价有关法律予以处罚。
同版引条前件
-/
def check_6796228f520e_72 : Rule :=
  ⟨⟨"6796228f520e", 20, 0, 0⟩, "环境影响评价文件未经批准或者备案，擅自开工建设的，由生态环境主管部门依照环境影响评价有关法律予以处罚"⟩
theorem rule_6796228f520e_72 (e : Evidence) :
    review check_6796228f520e_72 e = .triggerMatched ↔
      e.basis = check_6796228f520e_72.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_6796228f520e_72.remainder = .yes :=
  trigger_iff check_6796228f520e_72 e
example : tests check_6796228f520e_72 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第七十三条（节选）　违反本条例第二十一条规定，建设项目的水污染防治设施未经验收或者验收不合格，主体工程即投入生产或者使用的，由生态环境主管部门依照建设项目环境保护有关法律、行政法规予以处罚。
同版引条前件
-/
def check_6796228f520e_73 : Rule :=
  ⟨⟨"6796228f520e", 21, 0, 0⟩, "建设项目的水污染防治设施未经验收或者验收不合格，主体工程即投入生产或者使用的，由生态环境主管部门依照建设项目环境保护有关法律、行政法规予以处罚"⟩
theorem rule_6796228f520e_73 (e : Evidence) :
    review check_6796228f520e_73 e = .triggerMatched ↔
      e.basis = check_6796228f520e_73.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_6796228f520e_73.remainder = .yes :=
  trigger_iff check_6796228f520e_73 e
example : tests check_6796228f520e_73 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第八十五条（节选）　违反本条例第四十八条规定，向雨水收集口、雨水管道排放或者倾倒污水、污物和垃圾等废弃物的，由城镇排水主管部门依照排水管理的有关规定予以处罚。
同版引条前件
-/
def check_6796228f520e_85 : Rule :=
  ⟨⟨"6796228f520e", 48, 0, 0⟩, "向雨水收集口、雨水管道排放或者倾倒污水、污物和垃圾等废弃物的，由城镇排水主管部门依照排水管理的有关规定予以处罚"⟩
theorem rule_6796228f520e_85 (e : Evidence) :
    review check_6796228f520e_85 e = .triggerMatched ↔
      e.basis = check_6796228f520e_85.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_6796228f520e_85.remainder = .yes :=
  trigger_iff check_6796228f520e_85 e
example : tests check_6796228f520e_85 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第八十八条（节选）　违反本条例第五十五条规定，城镇污水集中处理设施运营单位或者污泥处理处置单位违法处理处置污泥的，由城镇排水主管部门依照排水管理的有关规定予以处罚。
同版引条前件
-/
def check_6796228f520e_88 : Rule :=
  ⟨⟨"6796228f520e", 55, 0, 0⟩, "城镇污水集中处理设施运营单位或者污泥处理处置单位违法处理处置污泥的，由城镇排水主管部门依照排水管理的有关规定予以处罚"⟩
theorem rule_6796228f520e_88 (e : Evidence) :
    review check_6796228f520e_88 e = .triggerMatched ↔
      e.basis = check_6796228f520e_88.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_6796228f520e_88.remainder = .yes :=
  trigger_iff check_6796228f520e_88 e
example : tests check_6796228f520e_88 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第三十六条（节选）　违反本条例第二十四条规定，海域使用权人建设海洋工程项目使用海域边界超过批准的海域使用界址线非法占用海域的，由海洋行政主管部门依照《中华人民共和国海域使用管理法》的有关规定予以处理。
同版引条前件
-/
def check_8d1b01266d62_36 : Rule :=
  ⟨⟨"8d1b01266d62", 24, 0, 0⟩, "海域使用权人建设海洋工程项目使用海域边界超过批准的海域使用界址线非法占用海域的，由海洋行政主管部门依照《中华人民共和国海域使用管理法》的有关规定予以处理"⟩
theorem rule_8d1b01266d62_36 (e : Evidence) :
    review check_8d1b01266d62_36 e = .triggerMatched ↔
      e.basis = check_8d1b01266d62_36.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_8d1b01266d62_36.remainder = .yes :=
  trigger_iff check_8d1b01266d62_36 e
example : tests check_8d1b01266d62_36 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第四十八条（节选）　违反本条例第二十八条规定，由有关行政主管部门依照相关法律法规进行处罚。
同版引条前件
-/
def check_39ebd596ca3b_48 : Rule :=
  ⟨⟨"39ebd596ca3b", 28, 0, 0⟩, "由有关行政主管部门依照相关法律法规进行处罚"⟩
theorem rule_39ebd596ca3b_48 (e : Evidence) :
    review check_39ebd596ca3b_48 e = .triggerMatched ↔
      e.basis = check_39ebd596ca3b_48.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_39ebd596ca3b_48.remainder = .yes :=
  trigger_iff check_39ebd596ca3b_48 e
example : tests check_39ebd596ca3b_48 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第五十五条（节选）　违反本条例第十三条第二款规定，在城市绿地范围内擅自增设建筑物、构筑物或者其它设施的，责令停止违法建设，限期改正，并依据有关法律法规予以处罚。
同版引款前件
-/
def check_99faa2112e8c_55 : Rule :=
  ⟨⟨"99faa2112e8c", 13, 2, 0⟩, "在城市绿地范围内擅自增设建筑物、构筑物或者其它设施的，责令停止违法建设，限期改正，并依据有关法律法规予以处罚"⟩
theorem rule_99faa2112e8c_55 (e : Evidence) :
    review check_99faa2112e8c_55 e = .triggerMatched ↔
      e.basis = check_99faa2112e8c_55.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_99faa2112e8c_55.remainder = .yes :=
  trigger_iff check_99faa2112e8c_55 e
example : tests check_99faa2112e8c_55 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第五十六条（节选）　违反本条例第十八条规定，建设项目未按照规划指标建设绿地的，由规划行政主管部门按照城乡规划法律法规予以处理。
同版引条前件
-/
def check_99faa2112e8c_56 : Rule :=
  ⟨⟨"99faa2112e8c", 18, 0, 0⟩, "建设项目未按照规划指标建设绿地的，由规划行政主管部门按照城乡规划法律法规予以处理"⟩
theorem rule_99faa2112e8c_56 (e : Evidence) :
    review check_99faa2112e8c_56 e = .triggerMatched ↔
      e.basis = check_99faa2112e8c_56.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_99faa2112e8c_56.remainder = .yes :=
  trigger_iff check_99faa2112e8c_56 e
example : tests check_99faa2112e8c_56 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第二十四条（节选）　违反本条例第十四条第二款规定的，由有关行政主管部门按照有关规定予以处理。
同版引款前件
-/
def check_0445e0254d69_24 : Rule :=
  ⟨⟨"0445e0254d69", 14, 2, 0⟩, "由有关行政主管部门按照有关规定予以处理"⟩
theorem rule_0445e0254d69_24 (e : Evidence) :
    review check_0445e0254d69_24 e = .triggerMatched ↔
      e.basis = check_0445e0254d69_24.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0445e0254d69_24.remainder = .yes :=
  trigger_iff check_0445e0254d69_24 e
example : tests check_0445e0254d69_24 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
