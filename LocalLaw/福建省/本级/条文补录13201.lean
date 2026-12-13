import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第十五条（节选）　住宅项目建设单位未按照规划要求配套建设居家养老服务设施的，自然资源和规划主管部门不予通过规划条件核实与土地核验。
完整前件与排除分支
-/
def check_d74f3835b931_15 : Rule :=
  ⟨"住宅项目建设单位未按照规划要求配套建设居家养老服务设施的", "自然资源和规划主管部门不予通过规划条件核实与土地核验", .exclusion⟩
theorem rule_d74f3835b931_15 (e : Evidence) :
    applyRule check_d74f3835b931_15 e = result check_d74f3835b931_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d74f3835b931_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d74f3835b931_15.response = .yes :=
  triggered_iff check_d74f3835b931_15 e
example : tests check_d74f3835b931_15 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第二十七条（节选）　经营性人力资源服务机构从事劳务派遣业务的，执行国家有关劳务派遣的规定。
完整前件与适用依据分支
-/
def check_863a85107256_27 : Rule :=
  ⟨"经营性人力资源服务机构从事劳务派遣业务的", "执行国家有关劳务派遣的规定", .referral⟩
theorem rule_863a85107256_27 (e : Evidence) :
    applyRule check_863a85107256_27 e = result check_863a85107256_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_863a85107256_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_863a85107256_27.response = .yes :=
  triggered_iff check_863a85107256_27 e
example : tests check_863a85107256_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第三十四条（节选）　闽台农业合作企业和台湾同胞个体工商户依法取得的土地承包经营权、建设用地使用权、林地使用权和海域使用权，因公共利益需要依法被收回的，有权获得相应的补偿。
完整前件与行权分支
-/
def check_ef0f175013c2_34 : Rule :=
  ⟨"闽台农业合作企业和台湾同胞个体工商户依法取得的土地承包经营权、建设用地使用权、林地使用权和海域使用权，因公共利益需要依法被收回的", "有权获得相应的补偿", .right⟩
theorem rule_ef0f175013c2_34 (e : Evidence) :
    applyRule check_ef0f175013c2_34 e = result check_ef0f175013c2_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ef0f175013c2_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ef0f175013c2_34.response = .yes :=
  triggered_iff check_ef0f175013c2_34 e
example : tests check_ef0f175013c2_34 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第三十二条（节选）　村（居）民委员会作为受赠人的，参照本条例执行。
完整前件与适用依据分支
-/
def check_6549541c9c36_32 : Rule :=
  ⟨"村（居）民委员会作为受赠人的", "参照本条例执行", .referral⟩
theorem rule_6549541c9c36_32 (e : Evidence) :
    applyRule check_6549541c9c36_32 e = result check_6549541c9c36_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6549541c9c36_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6549541c9c36_32.response = .yes :=
  triggered_iff check_6549541c9c36_32 e
example : tests check_6549541c9c36_32 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第三十三条（节选）　建设项目用地需拆迁地上建筑物、其他附着物的，由拆迁人持拆迁许可证、拆迁补偿安置协议和统一收回的原用地单位和个人的土地权利证书，向登记部门办理登记。
完整前件与指定办理分支
-/
def check_2e6325da2d62_33 : Rule :=
  ⟨"建设项目用地需拆迁地上建筑物、其他附着物的", "由拆迁人持拆迁许可证、拆迁补偿安置协议和统一收回的原用地单位和个人的土地权利证书，向登记部门办理登记", .assignment⟩
theorem rule_2e6325da2d62_33 (e : Evidence) :
    applyRule check_2e6325da2d62_33 e = result check_2e6325da2d62_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2e6325da2d62_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2e6325da2d62_33.response = .yes :=
  triggered_iff check_2e6325da2d62_33 e
example : tests check_2e6325da2d62_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第六十一条（节选）　违法占地处置有关部门和单位依照法律、法规及本条例规定履行土地管理监督检查等执法职责的，适用自然资源主管部门监督检查的有关规定。
完整前件与适用依据分支
-/
def check_a6764ba02342_61 : Rule :=
  ⟨"违法占地处置有关部门和单位依照法律、法规及本条例规定履行土地管理监督检查等执法职责的", "适用自然资源主管部门监督检查的有关规定", .referral⟩
theorem rule_a6764ba02342_61 (e : Evidence) :
    applyRule check_a6764ba02342_61 e = result check_a6764ba02342_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a6764ba02342_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a6764ba02342_61.response = .yes :=
  triggered_iff check_a6764ba02342_61 e
example : tests check_a6764ba02342_61 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第四十一条（节选）　宗教教职人员在省内跨县（市、区）或者设区的市从事宗教教务活动的，应当经离开地和目的地的宗教团体同意后，报相应的人民政府宗教事务部门备案。
完整前件与应办分支
-/
def check_ac423f2b220e_41 : Rule :=
  ⟨"宗教教职人员在省内跨县（市、区）或者设区的市从事宗教教务活动的", "应当经离开地和目的地的宗教团体同意后，报相应的人民政府宗教事务部门备案", .duty⟩
theorem rule_ac423f2b220e_41 (e : Evidence) :
    applyRule check_ac423f2b220e_41 e = result check_ac423f2b220e_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ac423f2b220e_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ac423f2b220e_41.response = .yes :=
  triggered_iff check_ac423f2b220e_41 e
example : tests check_ac423f2b220e_41 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801bc834340
原文节选
第二十条（节选）　违反本办法第七条、第八条规定，造成应用者经济损失的，推广方应当依法承担相应的民事责任。
完整前件与应办分支
-/
def check_80597f834cfb_20 : Rule :=
  ⟨"违反本办法第七条、第八条规定，造成应用者经济损失的", "推广方应当依法承担相应的民事责任", .duty⟩
theorem rule_80597f834cfb_20 (e : Evidence) :
    applyRule check_80597f834cfb_20 e = result check_80597f834cfb_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_80597f834cfb_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_80597f834cfb_20.response = .yes :=
  triggered_iff check_80597f834cfb_20 e
example : tests check_80597f834cfb_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第十四条（节选）　归侨、侨眷及其依法成立的社会团体在省内兴办公益事业，或者接受境外亲友、团体捐赠款物，用于公益事业的，参照《福建省华侨捐赠兴办公益事业管理条例》执行。
完整前件与适用依据分支
-/
def check_1d876f5b6e0a_14 : Rule :=
  ⟨"归侨、侨眷及其依法成立的社会团体在省内兴办公益事业，或者接受境外亲友、团体捐赠款物，用于公益事业的", "参照《福建省华侨捐赠兴办公益事业管理条例》执行", .referral⟩
theorem rule_1d876f5b6e0a_14 (e : Evidence) :
    applyRule check_1d876f5b6e0a_14 e = result check_1d876f5b6e0a_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1d876f5b6e0a_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1d876f5b6e0a_14.response = .yes :=
  triggered_iff check_1d876f5b6e0a_14 e
example : tests check_1d876f5b6e0a_14 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第二十五条（节选）　月基本工资或者津贴低于少尉军官基本工资标准的，按照少尉军官基本工资标准计算。
完整前件与适用依据分支
-/
def check_e28281b09d7b_25 : Rule :=
  ⟨"月基本工资或者津贴低于少尉军官基本工资标准的", "按照少尉军官基本工资标准计算", .referral⟩
theorem rule_e28281b09d7b_25 (e : Evidence) :
    applyRule check_e28281b09d7b_25 e = result check_e28281b09d7b_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e28281b09d7b_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e28281b09d7b_25.response = .yes :=
  triggered_iff check_e28281b09d7b_25 e
example : tests check_e28281b09d7b_25 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第三十二条（节选）　抵押人到期未能清偿债务或在抵押期间宣告解散、破产的，抵押权人有权依照法律、法规和抵押合同的约定处分抵押财产，并享有优先受偿权。
完整前件与行权分支
-/
def check_db10386e0afb_32 : Rule :=
  ⟨"抵押人到期未能清偿债务或在抵押期间宣告解散、破产的", "抵押权人有权依照法律、法规和抵押合同的约定处分抵押财产，并享有优先受偿权", .right⟩
theorem rule_db10386e0afb_32 (e : Evidence) :
    applyRule check_db10386e0afb_32 e = result check_db10386e0afb_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_db10386e0afb_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_db10386e0afb_32.response = .yes :=
  triggered_iff check_db10386e0afb_32 e
example : tests check_db10386e0afb_32 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第三条（节选）　属于非物质文化遗产组成部分的实物和场所，凡属文物的，适用文物保护法律法规的有关规定。
完整前件与适用依据分支
-/
def check_a7b32e078eb1_3 : Rule :=
  ⟨"属于非物质文化遗产组成部分的实物和场所，凡属文物的", "适用文物保护法律法规的有关规定", .referral⟩
theorem rule_a7b32e078eb1_3 (e : Evidence) :
    applyRule check_a7b32e078eb1_3 e = result check_a7b32e078eb1_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a7b32e078eb1_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a7b32e078eb1_3.response = .yes :=
  triggered_iff check_a7b32e078eb1_3 e
example : tests check_a7b32e078eb1_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第四十三条（节选）　非物质文化遗产专家库的专家在代表性项目名录、代表性传承人的评审过程中违反评审纪律规定，对评审结果的公正性造成影响的，由本级人民政府文化主管部门将其从专家库中除名，并向社会公布。
完整前件与指定办理分支
-/
def check_a7b32e078eb1_43 : Rule :=
  ⟨"非物质文化遗产专家库的专家在代表性项目名录、代表性传承人的评审过程中违反评审纪律规定，对评审结果的公正性造成影响的", "由本级人民政府文化主管部门将其从专家库中除名，并向社会公布", .assignment⟩
theorem rule_a7b32e078eb1_43 (e : Evidence) :
    applyRule check_a7b32e078eb1_43 e = result check_a7b32e078eb1_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a7b32e078eb1_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a7b32e078eb1_43.response = .yes :=
  triggered_iff check_a7b32e078eb1_43 e
example : tests check_a7b32e078eb1_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第五十三条（节选）　违反本条例规定，在风景名胜区内经核准的建设项目，未依法履行基本建设程序或者未申请办理规划条件核实、组织竣工验收的，依据有关法律、法规予以处理。
完整前件与适用依据分支
-/
def check_73e408255b19_53 : Rule :=
  ⟨"违反本条例规定，在风景名胜区内经核准的建设项目，未依法履行基本建设程序或者未申请办理规划条件核实、组织竣工验收的", "依据有关法律、法规予以处理", .referral⟩
theorem rule_73e408255b19_53 (e : Evidence) :
    applyRule check_73e408255b19_53 e = result check_73e408255b19_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_73e408255b19_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_73e408255b19_53.response = .yes :=
  triggered_iff check_73e408255b19_53 e
example : tests check_73e408255b19_53 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
