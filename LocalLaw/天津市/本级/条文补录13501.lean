import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《天津市乡、民族乡、镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348cf93627d2b
原文节选
第二条（节选）　乡、民族乡、镇人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照宪法和法律法规规定行使职权。
转引依据与办理记录
-/
def check_97138df545c7_2 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，", "宪法和法律法规规定", "行使职权", .direct⟩
theorem rule_97138df545c7_2 (e : Evidence) :
    documented check_97138df545c7_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_97138df545c7_2.matter = .yes ∧
      e.identified check_97138df545c7_2.basis = .yes ∧ e.fits check_97138df545c7_2.matter check_97138df545c7_2.basis = .yes ∧
      condition check_97138df545c7_2.mode e = true ∧ e.performed check_97138df545c7_2.basis check_97138df545c7_2.action = .yes :=
  documented_iff check_97138df545c7_2 e
example : tests check_97138df545c7_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第十七条（节选）　市和区人大常委会按照有备必审的要求完善审查工作机制，细化审查内容，规范审查程序，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查。
转引依据与办理记录
-/
def check_0c36f6d1d318_17 : Rule :=
  ⟨"市和区人大常委会", "有备必审的要求", "完善审查工作机制，细化审查内容，规范审查程序，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查", .direct⟩
theorem rule_0c36f6d1d318_17 (e : Evidence) :
    documented check_0c36f6d1d318_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_0c36f6d1d318_17.matter = .yes ∧
      e.identified check_0c36f6d1d318_17.basis = .yes ∧ e.fits check_0c36f6d1d318_17.matter check_0c36f6d1d318_17.basis = .yes ∧
      condition check_0c36f6d1d318_17.mode e = true ∧ e.performed check_0c36f6d1d318_17.basis check_0c36f6d1d318_17.action = .yes :=
  documented_iff check_0c36f6d1d318_17 e
example : tests check_0c36f6d1d318_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《天津市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683590ee2e0852
原文节选
第十九条（节选）　市人大常委会讨论、决定重大事项过程中，认为该重大事项需要由市人民代表大会讨论、决定的，经市人大常委会党组报市委同意后，按照法定程序进行。
转引依据与办理记录
-/
def check_d4c2df3fc5cd_19 : Rule :=
  ⟨"市人大常委会讨论、决定重大事项过程中，认为该重大事项需要由市人民代表大会讨论、决定的，经市人大常委会党组报市委同意后，", "法定程序", "进行", .direct⟩
theorem rule_d4c2df3fc5cd_19 (e : Evidence) :
    documented check_d4c2df3fc5cd_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_d4c2df3fc5cd_19.matter = .yes ∧
      e.identified check_d4c2df3fc5cd_19.basis = .yes ∧ e.fits check_d4c2df3fc5cd_19.matter check_d4c2df3fc5cd_19.basis = .yes ∧
      condition check_d4c2df3fc5cd_19.mode e = true ∧ e.performed check_d4c2df3fc5cd_19.basis check_d4c2df3fc5cd_19.action = .yes :=
  documented_iff check_d4c2df3fc5cd_19 e
example : tests check_d4c2df3fc5cd_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第二条（节选）　市人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，依照宪法和法律规定行使职权。
转引依据与办理记录
-/
def check_afc2181346ad_2 : Rule :=
  ⟨"市人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，", "宪法和法律规定", "行使职权", .direct⟩
theorem rule_afc2181346ad_2 (e : Evidence) :
    documented check_afc2181346ad_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_afc2181346ad_2.matter = .yes ∧
      e.identified check_afc2181346ad_2.basis = .yes ∧ e.fits check_afc2181346ad_2.matter check_afc2181346ad_2.basis = .yes ∧
      condition check_afc2181346ad_2.mode e = true ∧ e.performed check_afc2181346ad_2.basis check_afc2181346ad_2.action = .yes :=
  documented_iff check_afc2181346ad_2 e
example : tests check_afc2181346ad_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第三十七条（节选）　农民专业合作社的合并、分立、解散、清算和破产，依照国家相关法律、法规执行。
转引依据与办理记录
-/
def check_d0155772349b_37 : Rule :=
  ⟨"农民专业合作社的合并、分立、解散、清算和破产，", "国家相关法律、法规", "执行", .direct⟩
theorem rule_d0155772349b_37 (e : Evidence) :
    documented check_d0155772349b_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_d0155772349b_37.matter = .yes ∧
      e.identified check_d0155772349b_37.basis = .yes ∧ e.fits check_d0155772349b_37.matter check_d0155772349b_37.basis = .yes ∧
      condition check_d0155772349b_37.mode e = true ∧ e.performed check_d0155772349b_37.basis check_d0155772349b_37.action = .yes :=
  documented_iff check_d0155772349b_37 e
example : tests check_d0155772349b_37 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第十四条（节选）　华侨出国定居前承租的公有住房可以由其同住亲属在其出国定居后继续租住，按照本市居民同等标准缴纳房租。
转引依据与办理记录
-/
def check_afcb3a1cbe7d_14 : Rule :=
  ⟨"华侨出国定居前承租的公有住房可以由其同住亲属在其出国定居后继续租住，", "本市居民同等标准", "缴纳房租", .direct⟩
theorem rule_afcb3a1cbe7d_14 (e : Evidence) :
    documented check_afcb3a1cbe7d_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_afcb3a1cbe7d_14.matter = .yes ∧
      e.identified check_afcb3a1cbe7d_14.basis = .yes ∧ e.fits check_afcb3a1cbe7d_14.matter check_afcb3a1cbe7d_14.basis = .yes ∧
      condition check_afcb3a1cbe7d_14.mode e = true ∧ e.performed check_afcb3a1cbe7d_14.basis check_afcb3a1cbe7d_14.action = .yes :=
  documented_iff check_afcb3a1cbe7d_14 e
example : tests check_afcb3a1cbe7d_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第五十二条（节选）　本条例对地下空间规划管理未作规定的，依照有关规划管理的法律、法规规定办理。
补充转引与本地空缺记录
-/
def check_d03b7849f840_52 : Rule :=
  ⟨"本条例对地下空间规划管理未作规定的，", "有关规划管理的法律、法规规定", "办理", .gap⟩
theorem rule_d03b7849f840_52 (e : Evidence) :
    documented check_d03b7849f840_52 e = true ↔ e.sameVersion = true ∧ e.inScope check_d03b7849f840_52.matter = .yes ∧
      e.identified check_d03b7849f840_52.basis = .yes ∧ e.fits check_d03b7849f840_52.matter check_d03b7849f840_52.basis = .yes ∧
      condition check_d03b7849f840_52.mode e = true ∧ e.performed check_d03b7849f840_52.basis check_d03b7849f840_52.action = .yes :=
  documented_iff check_d03b7849f840_52 e
example : tests check_d03b7849f840_52 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第二十九条（节选）　修改近期建设规划的，组织编制机关应当对原规划的实施情况进行总结，对修改的必要性进行论证，并将修改后的近期建设规划按照原审批程序审批后，报总体规划审批机关备案。
转引依据与办理记录
-/
def check_c2f1437f4504_29 : Rule :=
  ⟨"修改近期建设规划的，组织编制机关应当对原规划的实施情况进行总结，对修改的必要性进行论证，并将修改后的近期建设规划", "原审批程序", "审批后，报总体规划审批机关备案", .direct⟩
theorem rule_c2f1437f4504_29 (e : Evidence) :
    documented check_c2f1437f4504_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_c2f1437f4504_29.matter = .yes ∧
      e.identified check_c2f1437f4504_29.basis = .yes ∧ e.fits check_c2f1437f4504_29.matter check_c2f1437f4504_29.basis = .yes ∧
      condition check_c2f1437f4504_29.mode e = true ∧ e.performed check_c2f1437f4504_29.basis check_c2f1437f4504_29.action = .yes :=
  documented_iff check_c2f1437f4504_29 e
example : tests check_c2f1437f4504_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第五十条（节选）　街道办事处区域内的村民委员会选举工作，也依照本办法执行。
转引依据与办理记录
-/
def check_86e101a0c174_50 : Rule :=
  ⟨"街道办事处区域内的村民委员会选举工作，也", "本办法", "执行", .direct⟩
theorem rule_86e101a0c174_50 (e : Evidence) :
    documented check_86e101a0c174_50 e = true ↔ e.sameVersion = true ∧ e.inScope check_86e101a0c174_50.matter = .yes ∧
      e.identified check_86e101a0c174_50.basis = .yes ∧ e.fits check_86e101a0c174_50.matter check_86e101a0c174_50.basis = .yes ∧
      condition check_86e101a0c174_50.mode e = true ∧ e.performed check_86e101a0c174_50.basis check_86e101a0c174_50.action = .yes :=
  documented_iff check_86e101a0c174_50 e
example : tests check_86e101a0c174_50 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
