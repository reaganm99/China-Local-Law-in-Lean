import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第二十八条（节选）　区人民政府应当按照管辖权限依法确定责任单位，与责任单位签订山体保护责任书，明确其山体保护责任，并向社会公布责任单位名录。
应为事项正反记录核对
-/
def check_351d3dfb8959_28 : Rule :=
  ⟨"区人民政府", .duty, "按照管辖权限依法确定责任单位，与责任单位签订山体保护责任书，明确其山体保护责任，并向社会公布责任单位名录"⟩
theorem rule_351d3dfb8959_28 (e : Evidence) :
    (review check_351d3dfb8959_28 e = present check_351d3dfb8959_28.mode ↔ eligible check_351d3dfb8959_28 e ∧
      e.confirms check_351d3dfb8959_28.conduct = .yes ∧ e.refutes check_351d3dfb8959_28.conduct = .no) ∧
    (review check_351d3dfb8959_28 e = absent check_351d3dfb8959_28.mode ↔ eligible check_351d3dfb8959_28 e ∧
      e.confirms check_351d3dfb8959_28.conduct = .no ∧ e.refutes check_351d3dfb8959_28.conduct = .yes) ∧
    (review check_351d3dfb8959_28 e = .conflict ↔ eligible check_351d3dfb8959_28 e ∧
      e.confirms check_351d3dfb8959_28.conduct = .yes ∧ e.refutes check_351d3dfb8959_28.conduct = .yes) :=
  outcomes check_351d3dfb8959_28 e
example : tests check_351d3dfb8959_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第六条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_27c17fb32b75_6 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_27c17fb32b75_6 (e : Evidence) :
    (review check_27c17fb32b75_6 e = present check_27c17fb32b75_6.mode ↔ eligible check_27c17fb32b75_6 e ∧
      e.confirms check_27c17fb32b75_6.conduct = .yes ∧ e.refutes check_27c17fb32b75_6.conduct = .no) ∧
    (review check_27c17fb32b75_6 e = absent check_27c17fb32b75_6.mode ↔ eligible check_27c17fb32b75_6 e ∧
      e.confirms check_27c17fb32b75_6.conduct = .no ∧ e.refutes check_27c17fb32b75_6.conduct = .yes) ∧
    (review check_27c17fb32b75_6 e = .conflict ↔ eligible check_27c17fb32b75_6 e ∧
      e.confirms check_27c17fb32b75_6.conduct = .yes ∧ e.refutes check_27c17fb32b75_6.conduct = .yes) :=
  outcomes check_27c17fb32b75_6 e
example : tests check_27c17fb32b75_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第四十四条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
应为事项正反记录核对
-/
def check_27c17fb32b75_44 : Rule :=
  ⟨"常务委员会会议审议地方性法规案时，", .duty, "邀请有关的市人民代表大会代表列席会议"⟩
theorem rule_27c17fb32b75_44 (e : Evidence) :
    (review check_27c17fb32b75_44 e = present check_27c17fb32b75_44.mode ↔ eligible check_27c17fb32b75_44 e ∧
      e.confirms check_27c17fb32b75_44.conduct = .yes ∧ e.refutes check_27c17fb32b75_44.conduct = .no) ∧
    (review check_27c17fb32b75_44 e = absent check_27c17fb32b75_44.mode ↔ eligible check_27c17fb32b75_44 e ∧
      e.confirms check_27c17fb32b75_44.conduct = .no ∧ e.refutes check_27c17fb32b75_44.conduct = .yes) ∧
    (review check_27c17fb32b75_44 e = .conflict ↔ eligible check_27c17fb32b75_44 e ∧
      e.confirms check_27c17fb32b75_44.conduct = .yes ∧ e.refutes check_27c17fb32b75_44.conduct = .yes) :=
  outcomes check_27c17fb32b75_44 e
example : tests check_27c17fb32b75_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第七十七条（节选）　省人民代表大会常务委员会会议审议报请批准的地方性法规，市人民代表大会常务委员会应当按照要求派员参加，听取意见，回答询问。
应为事项正反记录核对
-/
def check_27c17fb32b75_77 : Rule :=
  ⟨"省人民代表大会常务委员会会议审议报请批准的地方性法规，市人民代表大会常务委员会", .duty, "按照要求派员参加，听取意见，回答询问"⟩
theorem rule_27c17fb32b75_77 (e : Evidence) :
    (review check_27c17fb32b75_77 e = present check_27c17fb32b75_77.mode ↔ eligible check_27c17fb32b75_77 e ∧
      e.confirms check_27c17fb32b75_77.conduct = .yes ∧ e.refutes check_27c17fb32b75_77.conduct = .no) ∧
    (review check_27c17fb32b75_77 e = absent check_27c17fb32b75_77.mode ↔ eligible check_27c17fb32b75_77 e ∧
      e.confirms check_27c17fb32b75_77.conduct = .no ∧ e.refutes check_27c17fb32b75_77.conduct = .yes) ∧
    (review check_27c17fb32b75_77 e = .conflict ↔ eligible check_27c17fb32b75_77 e ∧
      e.confirms check_27c17fb32b75_77.conduct = .yes ∧ e.refutes check_27c17fb32b75_77.conduct = .yes) :=
  outcomes check_27c17fb32b75_77 e
example : tests check_27c17fb32b75_77 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第七十八条（节选）　地方性法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_27c17fb32b75_78 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_27c17fb32b75_78 (e : Evidence) :
    (review check_27c17fb32b75_78 e = present check_27c17fb32b75_78.mode ↔ eligible check_27c17fb32b75_78 e ∧
      e.confirms check_27c17fb32b75_78.conduct = .yes ∧ e.refutes check_27c17fb32b75_78.conduct = .no) ∧
    (review check_27c17fb32b75_78 e = absent check_27c17fb32b75_78.mode ↔ eligible check_27c17fb32b75_78 e ∧
      e.confirms check_27c17fb32b75_78.conduct = .no ∧ e.refutes check_27c17fb32b75_78.conduct = .yes) ∧
    (review check_27c17fb32b75_78 e = .conflict ↔ eligible check_27c17fb32b75_78 e ∧
      e.confirms check_27c17fb32b75_78.conduct = .yes ∧ e.refutes check_27c17fb32b75_78.conduct = .yes) :=
  outcomes check_27c17fb32b75_78 e
example : tests check_27c17fb32b75_78 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第二十六条（节选）　历史城区、历史文化街区和名镇名村的保护规划应当自本条例施行之日起一年内编制完成。
应为事项正反记录核对
-/
def check_05671ee0ffd9_26 : Rule :=
  ⟨"历史城区、历史文化街区和名镇名村的保护规划", .duty, "自本条例施行之日起一年内编制完成"⟩
theorem rule_05671ee0ffd9_26 (e : Evidence) :
    (review check_05671ee0ffd9_26 e = present check_05671ee0ffd9_26.mode ↔ eligible check_05671ee0ffd9_26 e ∧
      e.confirms check_05671ee0ffd9_26.conduct = .yes ∧ e.refutes check_05671ee0ffd9_26.conduct = .no) ∧
    (review check_05671ee0ffd9_26 e = absent check_05671ee0ffd9_26.mode ↔ eligible check_05671ee0ffd9_26 e ∧
      e.confirms check_05671ee0ffd9_26.conduct = .no ∧ e.refutes check_05671ee0ffd9_26.conduct = .yes) ∧
    (review check_05671ee0ffd9_26 e = .conflict ↔ eligible check_05671ee0ffd9_26 e ∧
      e.confirms check_05671ee0ffd9_26.conduct = .yes ∧ e.refutes check_05671ee0ffd9_26.conduct = .yes) :=
  outcomes check_05671ee0ffd9_26 e
example : tests check_05671ee0ffd9_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第二十七条（节选）　保护规划应当与国土空间规划相衔接、规划期限相一致。
应为事项正反记录核对
-/
def check_05671ee0ffd9_27 : Rule :=
  ⟨"保护规划", .duty, "与国土空间规划相衔接、规划期限相一致"⟩
theorem rule_05671ee0ffd9_27 (e : Evidence) :
    (review check_05671ee0ffd9_27 e = present check_05671ee0ffd9_27.mode ↔ eligible check_05671ee0ffd9_27 e ∧
      e.confirms check_05671ee0ffd9_27.conduct = .yes ∧ e.refutes check_05671ee0ffd9_27.conduct = .no) ∧
    (review check_05671ee0ffd9_27 e = absent check_05671ee0ffd9_27.mode ↔ eligible check_05671ee0ffd9_27 e ∧
      e.confirms check_05671ee0ffd9_27.conduct = .no ∧ e.refutes check_05671ee0ffd9_27.conduct = .yes) ∧
    (review check_05671ee0ffd9_27 e = .conflict ↔ eligible check_05671ee0ffd9_27 e ∧
      e.confirms check_05671ee0ffd9_27.conduct = .yes ∧ e.refutes check_05671ee0ffd9_27.conduct = .yes) :=
  outcomes check_05671ee0ffd9_27 e
example : tests check_05671ee0ffd9_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文节选
第四条（节选）　农贸市场的建设和管理应当坚持政府引导、统筹规划、市场运作、规范管理，体现公益性、民生性、便利性功能。
应为事项正反记录核对
-/
def check_1ad7fd2212c1_4 : Rule :=
  ⟨"农贸市场的建设和管理", .duty, "坚持政府引导、统筹规划、市场运作、规范管理，体现公益性、民生性、便利性功能"⟩
theorem rule_1ad7fd2212c1_4 (e : Evidence) :
    (review check_1ad7fd2212c1_4 e = present check_1ad7fd2212c1_4.mode ↔ eligible check_1ad7fd2212c1_4 e ∧
      e.confirms check_1ad7fd2212c1_4.conduct = .yes ∧ e.refutes check_1ad7fd2212c1_4.conduct = .no) ∧
    (review check_1ad7fd2212c1_4 e = absent check_1ad7fd2212c1_4.mode ↔ eligible check_1ad7fd2212c1_4 e ∧
      e.confirms check_1ad7fd2212c1_4.conduct = .no ∧ e.refutes check_1ad7fd2212c1_4.conduct = .yes) ∧
    (review check_1ad7fd2212c1_4 e = .conflict ↔ eligible check_1ad7fd2212c1_4 e ∧
      e.confirms check_1ad7fd2212c1_4.conduct = .yes ∧ e.refutes check_1ad7fd2212c1_4.conduct = .yes) :=
  outcomes check_1ad7fd2212c1_4 e
example : tests check_1ad7fd2212c1_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第三十九条（节选）　单位和个人应当按照规定的时间和地点投放废旧家具、大型包装等大件垃圾。
应为事项正反记录核对
-/
def check_e4c724de63d9_39 : Rule :=
  ⟨"单位和个人", .duty, "按照规定的时间和地点投放废旧家具、大型包装等大件垃圾"⟩
theorem rule_e4c724de63d9_39 (e : Evidence) :
    (review check_e4c724de63d9_39 e = present check_e4c724de63d9_39.mode ↔ eligible check_e4c724de63d9_39 e ∧
      e.confirms check_e4c724de63d9_39.conduct = .yes ∧ e.refutes check_e4c724de63d9_39.conduct = .no) ∧
    (review check_e4c724de63d9_39 e = absent check_e4c724de63d9_39.mode ↔ eligible check_e4c724de63d9_39 e ∧
      e.confirms check_e4c724de63d9_39.conduct = .no ∧ e.refutes check_e4c724de63d9_39.conduct = .yes) ∧
    (review check_e4c724de63d9_39 e = .conflict ↔ eligible check_e4c724de63d9_39 e ∧
      e.confirms check_e4c724de63d9_39.conduct = .yes ∧ e.refutes check_e4c724de63d9_39.conduct = .yes) :=
  outcomes check_e4c724de63d9_39 e
example : tests check_e4c724de63d9_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第二十三条（节选）　任何单位和个人有权对危害或者损坏海绵城市设施的行为进行劝阻、制止，并向城市管理部门或者其他有关部门举报。
权利行使正反记录核对
-/
def check_23566d75acb0_23 : Rule :=
  ⟨"任何单位和个人", .right, "对危害或者损坏海绵城市设施的行为进行劝阻、制止，并向城市管理部门或者其他有关部门举报"⟩
theorem rule_23566d75acb0_23 (e : Evidence) :
    (review check_23566d75acb0_23 e = present check_23566d75acb0_23.mode ↔ eligible check_23566d75acb0_23 e ∧
      e.confirms check_23566d75acb0_23.conduct = .yes ∧ e.refutes check_23566d75acb0_23.conduct = .no) ∧
    (review check_23566d75acb0_23 e = absent check_23566d75acb0_23.mode ↔ eligible check_23566d75acb0_23 e ∧
      e.confirms check_23566d75acb0_23.conduct = .no ∧ e.refutes check_23566d75acb0_23.conduct = .yes) ∧
    (review check_23566d75acb0_23 e = .conflict ↔ eligible check_23566d75acb0_23 e ∧
      e.confirms check_23566d75acb0_23.conduct = .yes ∧ e.refutes check_23566d75acb0_23.conduct = .yes) :=
  outcomes check_23566d75acb0_23 e
example : tests check_23566d75acb0_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .rightExercised, .pending, .rightUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第二十八条（节选）　老窖池、老作坊和储酒空间因企业破产或者不可抗力等原因，无法继续正常使用和养护的，所有人、管理人或者使用人可以申请退出名录。
可选事项正反记录核对
-/
def check_98c468a8704c_28 : Rule :=
  ⟨"老窖池、老作坊和储酒空间因企业破产或者不可抗力等原因，无法继续正常使用和养护的，所有人、管理人或者使用人", .choice, "申请退出名录"⟩
theorem rule_98c468a8704c_28 (e : Evidence) :
    (review check_98c468a8704c_28 e = present check_98c468a8704c_28.mode ↔ eligible check_98c468a8704c_28 e ∧
      e.confirms check_98c468a8704c_28.conduct = .yes ∧ e.refutes check_98c468a8704c_28.conduct = .no) ∧
    (review check_98c468a8704c_28 e = absent check_98c468a8704c_28.mode ↔ eligible check_98c468a8704c_28 e ∧
      e.confirms check_98c468a8704c_28.conduct = .no ∧ e.refutes check_98c468a8704c_28.conduct = .yes) ∧
    (review check_98c468a8704c_28 e = .conflict ↔ eligible check_98c468a8704c_28 e ∧
      e.confirms check_98c468a8704c_28.conduct = .yes ∧ e.refutes check_98c468a8704c_28.conduct = .yes) :=
  outcomes check_98c468a8704c_28 e
example : tests check_98c468a8704c_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
