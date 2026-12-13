import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《福建省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280469224607
原文节选
第八条（节选）　主任会议召开的时间和议题，由秘书长征求有关方面意见后提出建议，报常务委员会主任或者主任委托的副主任确定。
明列事项的承办核对
-/
def check_08620a7be872_8 : Rule :=
  ⟨"主任会议召开的时间和议题", .matter, "秘书长征求有关方面意见后提出建议，报常务委员会主任或者主任委托的副主任确定"⟩
theorem rule_08620a7be872_8 (e : Evidence) :
    review check_08620a7be872_8 e = .recorded ↔ e.scope check_08620a7be872_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_08620a7be872_8 e = .yes ∧ e.office check_08620a7be872_8.handling = .yes ∧
      e.action check_08620a7be872_8.handling = .yes :=
  recorded_iff check_08620a7be872_8 e
example : tests check_08620a7be872_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第二十三条（节选）　省高级人民法院审判委员会委员、庭长、副庭长、审判员，福州铁路运输法院院长、副院长、审判委员会委员、庭长、副庭长、审判员，省人民检察院检察委员会委员、检察员，福州铁路运输检察院检察长、副检察长、检察委员会委员、检察员的任命书，由省人大常委会主任委托提名人代为颁发。
明列事项的承办核对
-/
def check_810702b3ed5d_23 : Rule :=
  ⟨"省高级人民法院审判委员会委员、庭长、副庭长、审判员，福州铁路运输法院院长、副院长、审判委员会委员、庭长、副庭长、审判员，省人民检察院检察委员会委员、检察员，福州铁路运输检察院检察长、副检察长、检察委员会委员、检察员的任命书", .matter, "省人大常委会主任委托提名人代为颁发"⟩
theorem rule_810702b3ed5d_23 (e : Evidence) :
    review check_810702b3ed5d_23 e = .recorded ↔ e.scope check_810702b3ed5d_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_810702b3ed5d_23 e = .yes ∧ e.office check_810702b3ed5d_23.handling = .yes ∧
      e.action check_810702b3ed5d_23.handling = .yes :=
  recorded_iff check_810702b3ed5d_23 e
example : tests check_810702b3ed5d_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第四十七条（节选）　常务委员会全体会议或者联组会议安排对有关议题进行审议的时候，常务委员会组成人员要求发言的，由会议主持人安排，按顺序发言。
明示前提的承办核对
-/
def check_4a0f2003a56d_47 : Rule :=
  ⟨"常务委员会全体会议或者联组会议安排对有关议题进行审议的时候，常务委员会组成人员要求发言的", .ifCase, "会议主持人安排，按顺序发言"⟩
theorem rule_4a0f2003a56d_47 (e : Evidence) :
    review check_4a0f2003a56d_47 e = .recorded ↔ e.scope check_4a0f2003a56d_47.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4a0f2003a56d_47 e = .yes ∧ e.office check_4a0f2003a56d_47.handling = .yes ∧
      e.action check_4a0f2003a56d_47.handling = .yes :=
  recorded_iff check_4a0f2003a56d_47 e
example : tests check_4a0f2003a56d_47 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第四十二条（节选）　常务委员会组成人员的人选，省人民政府省长、副省长的人选，省监察委员会主任的人选，省高级人民法院院长和省人民检察院检察长的人选，由主席团或者省人民代表大会代表三十人以上书面联合提名。
明列事项的承办核对
-/
def check_5c39907991c8_42 : Rule :=
  ⟨"常务委员会组成人员的人选，省人民政府省长、副省长的人选，省监察委员会主任的人选，省高级人民法院院长和省人民检察院检察长的人选", .matter, "主席团或者省人民代表大会代表三十人以上书面联合提名"⟩
theorem rule_5c39907991c8_42 (e : Evidence) :
    review check_5c39907991c8_42 e = .recorded ↔ e.scope check_5c39907991c8_42.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5c39907991c8_42 e = .yes ∧ e.office check_5c39907991c8_42.handling = .yes ∧
      e.action check_5c39907991c8_42.handling = .yes :=
  recorded_iff check_5c39907991c8_42 e
example : tests check_5c39907991c8_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第二十九条（节选）　对强迫华侨捐赠或者向华侨摊派的单位或者个人，由主管单位或者上一级人民政府分别情况作出处理。
明列事项的承办核对
-/
def check_6549541c9c36_29 : Rule :=
  ⟨"对强迫华侨捐赠或者向华侨摊派的单位或者个人", .matter, "主管单位或者上一级人民政府分别情况作出处理"⟩
theorem rule_6549541c9c36_29 (e : Evidence) :
    review check_6549541c9c36_29 e = .recorded ↔ e.scope check_6549541c9c36_29.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6549541c9c36_29 e = .yes ∧ e.office check_6549541c9c36_29.handling = .yes ∧
      e.action check_6549541c9c36_29.handling = .yes :=
  recorded_iff check_6549541c9c36_29 e
example : tests check_6549541c9c36_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第五十六条（节选）　县、乡两级人民代表大会代表的代表职务被罢免的、代表辞去代表职务被接受的、代表调离或者迁出本行政区域代表资格自行终止的，由县级人民代表大会常务委员会或者乡镇人民代表大会主席团予以公告。
明示前提的承办核对
-/
def check_27c48bbf3fdd_56 : Rule :=
  ⟨"县、乡两级人民代表大会代表的代表职务被罢免的、代表辞去代表职务被接受的、代表调离或者迁出本行政区域代表资格自行终止的", .ifCase, "县级人民代表大会常务委员会或者乡镇人民代表大会主席团予以公告"⟩
theorem rule_27c48bbf3fdd_56 (e : Evidence) :
    review check_27c48bbf3fdd_56 e = .recorded ↔ e.scope check_27c48bbf3fdd_56.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_27c48bbf3fdd_56 e = .yes ∧ e.office check_27c48bbf3fdd_56.handling = .yes ∧
      e.action check_27c48bbf3fdd_56.handling = .yes :=
  recorded_iff check_27c48bbf3fdd_56 e
example : tests check_27c48bbf3fdd_56 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df70e8c2e4e24
原文节选
第八条（节选）　年度讨论、决定的重大事项议题或者报告的时间需要临时调整的，由人大常委会办事机构报人大常委会主任会议决定。
明示前提的承办核对
-/
def check_08c489470381_8 : Rule :=
  ⟨"年度讨论、决定的重大事项议题或者报告的时间需要临时调整的", .ifCase, "人大常委会办事机构报人大常委会主任会议决定"⟩
theorem rule_08c489470381_8 (e : Evidence) :
    review check_08c489470381_8 e = .recorded ↔ e.scope check_08c489470381_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_08c489470381_8 e = .yes ∧ e.office check_08c489470381_8.handling = .yes ∧
      e.action check_08c489470381_8.handling = .yes :=
  recorded_iff check_08c489470381_8 e
example : tests check_08c489470381_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第三十五条（节选）　变更登记申请以及变更地籍调查结果经审核、批准后，由登记部门注册登记，注销、换发或者更改土地证书。
所列节点之后的承办核对
-/
def check_2e6325da2d62_35 : Rule :=
  ⟨"变更登记申请以及变更地籍调查结果经审核、批准后", .later, "登记部门注册登记，注销、换发或者更改土地证书"⟩
theorem rule_2e6325da2d62_35 (e : Evidence) :
    review check_2e6325da2d62_35 e = .recorded ↔ e.scope check_2e6325da2d62_35.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2e6325da2d62_35 e = .yes ∧ e.office check_2e6325da2d62_35.handling = .yes ∧
      e.action check_2e6325da2d62_35.handling = .yes :=
  recorded_iff check_2e6325da2d62_35 e
example : tests check_2e6325da2d62_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第三十六条（节选）　弄虚作假骗取见义勇为荣誉称号或者相关利益的，由原授予机关撤销其荣誉称号，追回所获奖励及其他相关利益。
明示前提的承办核对
-/
def check_0f8ef197873c_36 : Rule :=
  ⟨"弄虚作假骗取见义勇为荣誉称号或者相关利益的", .ifCase, "原授予机关撤销其荣誉称号，追回所获奖励及其他相关利益"⟩
theorem rule_0f8ef197873c_36 (e : Evidence) :
    review check_0f8ef197873c_36 e = .recorded ↔ e.scope check_0f8ef197873c_36.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0f8ef197873c_36 e = .yes ∧ e.office check_0f8ef197873c_36.handling = .yes ∧
      e.action check_0f8ef197873c_36.handling = .yes :=
  recorded_iff check_0f8ef197873c_36 e
example : tests check_0f8ef197873c_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文节选
第十二条（节选）　村民委员会不公告的，由乡、民族乡、镇的人民政府督促村民委员会公告。
明示前提的承办核对
-/
def check_e013f4ca8f2e_12 : Rule :=
  ⟨"村民委员会不公告的", .ifCase, "乡、民族乡、镇的人民政府督促村民委员会公告"⟩
theorem rule_e013f4ca8f2e_12 (e : Evidence) :
    review check_e013f4ca8f2e_12 e = .recorded ↔ e.scope check_e013f4ca8f2e_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e013f4ca8f2e_12 e = .yes ∧ e.office check_e013f4ca8f2e_12.handling = .yes ∧
      e.action check_e013f4ca8f2e_12.handling = .yes :=
  recorded_iff check_e013f4ca8f2e_12 e
example : tests check_e013f4ca8f2e_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省扫除文盲工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d16e446f
原文节选
第二条（节选）　对丧失学习能力者的鉴定，由县级人民政府教育行政管理部门组织进行。
明列事项的承办核对
-/
def check_7db38cd1d778_2 : Rule :=
  ⟨"对丧失学习能力者的鉴定", .matter, "县级人民政府教育行政管理部门组织进行"⟩
theorem rule_7db38cd1d778_2 (e : Evidence) :
    review check_7db38cd1d778_2 e = .recorded ↔ e.scope check_7db38cd1d778_2.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7db38cd1d778_2 e = .yes ∧ e.office check_7db38cd1d778_2.handling = .yes ∧
      e.action check_7db38cd1d778_2.handling = .yes :=
  recorded_iff check_7db38cd1d778_2 e
example : tests check_7db38cd1d778_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第二十三条（节选）　义务兵家庭优待金实行城乡统一标准，由批准入伍地县级人民政府发放。
明列事项的承办核对
-/
def check_e28281b09d7b_23 : Rule :=
  ⟨"义务兵家庭优待金实行城乡统一标准", .matter, "批准入伍地县级人民政府发放"⟩
theorem rule_e28281b09d7b_23 (e : Evidence) :
    review check_e28281b09d7b_23 e = .recorded ↔ e.scope check_e28281b09d7b_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e28281b09d7b_23 e = .yes ∧ e.office check_e28281b09d7b_23.handling = .yes ∧
      e.action check_e28281b09d7b_23.handling = .yes :=
  recorded_iff check_e28281b09d7b_23 e
example : tests check_e28281b09d7b_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第十一条（节选）　自然保护小区（点），由县级林业行政主管部门会同乡、村或有关单位进行规划，报县级以上人民政府批准，并登记造册，建立档案。
明列事项的承办核对
-/
def check_8c2a5e439b99_11 : Rule :=
  ⟨"自然保护小区（点）", .matter, "县级林业行政主管部门会同乡、村或有关单位进行规划，报县级以上人民政府批准，并登记造册，建立档案"⟩
theorem rule_8c2a5e439b99_11 (e : Evidence) :
    review check_8c2a5e439b99_11 e = .recorded ↔ e.scope check_8c2a5e439b99_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8c2a5e439b99_11 e = .yes ∧ e.office check_8c2a5e439b99_11.handling = .yes ∧
      e.action check_8c2a5e439b99_11.handling = .yes :=
  recorded_iff check_8c2a5e439b99_11 e
example : tests check_8c2a5e439b99_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第二十条（节选）　实行封山育林，由县级人民政府林业主管部门设计，乡（镇）人民政府负责实施。
明列事项的承办核对
-/
def check_16e65e9f344c_20 : Rule :=
  ⟨"实行封山育林", .matter, "县级人民政府林业主管部门设计，乡（镇）人民政府负责实施"⟩
theorem rule_16e65e9f344c_20 (e : Evidence) :
    review check_16e65e9f344c_20 e = .recorded ↔ e.scope check_16e65e9f344c_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_16e65e9f344c_20 e = .yes ∧ e.office check_16e65e9f344c_20.handling = .yes ∧
      e.action check_16e65e9f344c_20.handling = .yes :=
  recorded_iff check_16e65e9f344c_20 e
example : tests check_16e65e9f344c_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第四十二条（节选）　因保护确需迁出居民的，由国家公园所在地设区的市、县（市、区）人民政府和武夷山国家公园管理机构按照职责，依法给予补偿安置。
明示前提的承办核对
-/
def check_3111ea86d4ef_42 : Rule :=
  ⟨"因保护确需迁出居民的", .ifCase, "国家公园所在地设区的市、县（市、区）人民政府和武夷山国家公园管理机构按照职责，依法给予补偿安置"⟩
theorem rule_3111ea86d4ef_42 (e : Evidence) :
    review check_3111ea86d4ef_42 e = .recorded ↔ e.scope check_3111ea86d4ef_42.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3111ea86d4ef_42 e = .yes ∧ e.office check_3111ea86d4ef_42.handling = .yes ∧
      e.action check_3111ea86d4ef_42.handling = .yes :=
  recorded_iff check_3111ea86d4ef_42 e
example : tests check_3111ea86d4ef_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第四十八条（节选）　城市人民政府确定相关部门管理的城市内河，由相关部门依据法定职责实施管理，并做好与主河道管理的衔接。
明列事项的承办核对
-/
def check_798fa7fb70fa_48 : Rule :=
  ⟨"城市人民政府确定相关部门管理的城市内河", .matter, "相关部门依据法定职责实施管理，并做好与主河道管理的衔接"⟩
theorem rule_798fa7fb70fa_48 (e : Evidence) :
    review check_798fa7fb70fa_48 e = .recorded ↔ e.scope check_798fa7fb70fa_48.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_798fa7fb70fa_48 e = .yes ∧ e.office check_798fa7fb70fa_48.handling = .yes ∧
      e.action check_798fa7fb70fa_48.handling = .yes :=
  recorded_iff check_798fa7fb70fa_48 e
example : tests check_798fa7fb70fa_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
