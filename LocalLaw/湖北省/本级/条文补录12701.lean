import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文节选
第三条（节选）　本条例所称人力资源市场，是指人力资源的供给方与需求方通过市场机制实现人力资源交流配置，以及人力资源服务机构为供需双方提供相关服务行为的总称。
本法规术语与完整定义的双向比对
-/
def check_e89c8cff8cf9_3 : Rule :=
  ⟨"人力资源市场", "人力资源的供给方与需求方通过市场机制实现人力资源交流配置，以及人力资源服务机构为供需双方提供相关服务行为的总称"⟩
theorem rule_e89c8cff8cf9_3 (e : Review) :
    assess check_e89c8cff8cf9_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e89c8cff8cf9_3.term = .yes ∧
      ((e.description check_e89c8cff8cf9_3.meaning = .yes ∧ e.usage check_e89c8cff8cf9_3.term = .no) ∨
       (e.description check_e89c8cff8cf9_3.meaning = .no ∧ e.usage check_e89c8cff8cf9_3.term = .yes)) :=
  conflict_iff check_e89c8cff8cf9_3 e
example : tests check_e89c8cff8cf9_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第二条（节选）　本规则所称常委会组成人员，是指常委会主任、副主任、秘书长和委员。
本法规术语与完整定义的双向比对
-/
def check_38997af1f283_2 : Rule :=
  ⟨"常委会组成人员", "常委会主任、副主任、秘书长和委员"⟩
theorem rule_38997af1f283_2 (e : Review) :
    assess check_38997af1f283_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_38997af1f283_2.term = .yes ∧
      ((e.description check_38997af1f283_2.meaning = .yes ∧ e.usage check_38997af1f283_2.term = .no) ∨
       (e.description check_38997af1f283_2.meaning = .no ∧ e.usage check_38997af1f283_2.term = .yes)) :=
  conflict_iff check_38997af1f283_2 e
example : tests check_38997af1f283_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第九条（节选）　本条例所称国家出资企业，是指各级人民政府出资的国有独资企业、国有独资公司，以及国有资本控股公司、国有资本参股公司。
本法规术语与完整定义的双向比对
-/
def check_1607f82761db_9 : Rule :=
  ⟨"国家出资企业", "各级人民政府出资的国有独资企业、国有独资公司，以及国有资本控股公司、国有资本参股公司"⟩
theorem rule_1607f82761db_9 (e : Review) :
    assess check_1607f82761db_9 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1607f82761db_9.term = .yes ∧
      ((e.description check_1607f82761db_9.meaning = .yes ∧ e.usage check_1607f82761db_9.term = .no) ∨
       (e.description check_1607f82761db_9.meaning = .no ∧ e.usage check_1607f82761db_9.term = .yes)) :=
  conflict_iff check_1607f82761db_9 e
example : tests check_1607f82761db_9 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第二条（节选）　本条例所称企业负担监督是指对国家机关、组织、事业单位及其工作人员违反法律、法规和规章规定，增加企业人力、财力和物力负担的行为的监督。
本法规术语与完整定义的双向比对
-/
def check_26ab622a738a_2 : Rule :=
  ⟨"企业负担监督", "对国家机关、组织、事业单位及其工作人员违反法律、法规和规章规定，增加企业人力、财力和物力负担的行为的监督"⟩
theorem rule_26ab622a738a_2 (e : Review) :
    assess check_26ab622a738a_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_26ab622a738a_2.term = .yes ∧
      ((e.description check_26ab622a738a_2.meaning = .yes ∧ e.usage check_26ab622a738a_2.term = .no) ∨
       (e.description check_26ab622a738a_2.meaning = .no ∧ e.usage check_26ab622a738a_2.term = .yes)) :=
  conflict_iff check_26ab622a738a_2 e
example : tests check_26ab622a738a_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第三条（节选）　本条例所称公共法律服务，是指由政府主导、社会参与，为保障公民、法人和其他组织基本法律需求而组织提供的法律服务、服务保障措施以及其他相关服务事项。
本法规术语与完整定义的双向比对
-/
def check_bd33d7233293_3 : Rule :=
  ⟨"公共法律服务", "由政府主导、社会参与，为保障公民、法人和其他组织基本法律需求而组织提供的法律服务、服务保障措施以及其他相关服务事项"⟩
theorem rule_bd33d7233293_3 (e : Review) :
    assess check_bd33d7233293_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bd33d7233293_3.term = .yes ∧
      ((e.description check_bd33d7233293_3.meaning = .yes ∧ e.usage check_bd33d7233293_3.term = .no) ∨
       (e.description check_bd33d7233293_3.meaning = .no ∧ e.usage check_bd33d7233293_3.term = .yes)) :=
  conflict_iff check_bd33d7233293_3 e
example : tests check_bd33d7233293_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文节选
第二条（节选）　本条例所称农业机械，是指用于农业生产及其产品初加工等相关农事活动的机械、设备。
本法规术语与完整定义的双向比对
-/
def check_8b7b746f2e6a_2 : Rule :=
  ⟨"农业机械", "用于农业生产及其产品初加工等相关农事活动的机械、设备"⟩
theorem rule_8b7b746f2e6a_2 (e : Review) :
    assess check_8b7b746f2e6a_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8b7b746f2e6a_2.term = .yes ∧
      ((e.description check_8b7b746f2e6a_2.meaning = .yes ∧ e.usage check_8b7b746f2e6a_2.term = .no) ∨
       (e.description check_8b7b746f2e6a_2.meaning = .no ∧ e.usage check_8b7b746f2e6a_2.term = .yes)) :=
  conflict_iff check_8b7b746f2e6a_2 e
example : tests check_8b7b746f2e6a_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第二条（节选）　本条例所称分洪区，是指经国家和省批准的分蓄洪区、滞洪区、行洪区。
本法规术语与完整定义的双向比对
-/
def check_65e679f0a48d_2 : Rule :=
  ⟨"分洪区", "经国家和省批准的分蓄洪区、滞洪区、行洪区"⟩
theorem rule_65e679f0a48d_2 (e : Review) :
    assess check_65e679f0a48d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_65e679f0a48d_2.term = .yes ∧
      ((e.description check_65e679f0a48d_2.meaning = .yes ∧ e.usage check_65e679f0a48d_2.term = .no) ∨
       (e.description check_65e679f0a48d_2.meaning = .no ∧ e.usage check_65e679f0a48d_2.term = .yes)) :=
  conflict_iff check_65e679f0a48d_2 e
example : tests check_65e679f0a48d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖北省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177c9d1c7744fd2
原文节选
第三条（节选）　本条例所称格式条款是指经营者为了重复使用而预先拟定，并在订立合同时未与消费者协商的条款。
本法规术语与完整定义的双向比对
-/
def check_9334f90994ee_3 : Rule :=
  ⟨"格式条款", "经营者为了重复使用而预先拟定，并在订立合同时未与消费者协商的条款"⟩
theorem rule_9334f90994ee_3 (e : Review) :
    assess check_9334f90994ee_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9334f90994ee_3.term = .yes ∧
      ((e.description check_9334f90994ee_3.meaning = .yes ∧ e.usage check_9334f90994ee_3.term = .no) ∨
       (e.description check_9334f90994ee_3.meaning = .no ∧ e.usage check_9334f90994ee_3.term = .yes)) :=
  conflict_iff check_9334f90994ee_3 e
example : tests check_9334f90994ee_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第三十九条（节选）　本办法所称学校是指普通中小学、特殊教育学校、中等职业学校、专门学校。
本法规术语与完整定义的双向比对
-/
def check_2ebef7767791_39 : Rule :=
  ⟨"学校", "普通中小学、特殊教育学校、中等职业学校、专门学校"⟩
theorem rule_2ebef7767791_39 (e : Review) :
    assess check_2ebef7767791_39 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2ebef7767791_39.term = .yes ∧
      ((e.description check_2ebef7767791_39.meaning = .yes ∧ e.usage check_2ebef7767791_39.term = .no) ∨
       (e.description check_2ebef7767791_39.meaning = .no ∧ e.usage check_2ebef7767791_39.term = .yes)) :=
  conflict_iff check_2ebef7767791_39 e
example : tests check_2ebef7767791_39 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第五十三条（节选）　本条例所称学校是指普通中小学、特殊教育学校、中等职业学校、专门学校等各类学校。
本法规术语与完整定义的双向比对
-/
def check_ab603a8d45d2_53 : Rule :=
  ⟨"学校", "普通中小学、特殊教育学校、中等职业学校、专门学校等各类学校"⟩
theorem rule_ab603a8d45d2_53 (e : Review) :
    assess check_ab603a8d45d2_53 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ab603a8d45d2_53.term = .yes ∧
      ((e.description check_ab603a8d45d2_53.meaning = .yes ∧ e.usage check_ab603a8d45d2_53.term = .no) ∨
       (e.description check_ab603a8d45d2_53.meaning = .no ∧ e.usage check_ab603a8d45d2_53.term = .yes)) :=
  conflict_iff check_ab603a8d45d2_53 e
example : tests check_ab603a8d45d2_53 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文节选
第二条（节选）　本条例所称爱国卫生工作是指强化全民健康意识，养成文明卫生习惯，改善卫生条件，减少健康危害因素，提高公民健康水平的社会性、群众性卫生活动。
本法规术语与完整定义的双向比对
-/
def check_9b9720f8ac2b_2 : Rule :=
  ⟨"爱国卫生工作", "强化全民健康意识，养成文明卫生习惯，改善卫生条件，减少健康危害因素，提高公民健康水平的社会性、群众性卫生活动"⟩
theorem rule_9b9720f8ac2b_2 (e : Review) :
    assess check_9b9720f8ac2b_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9b9720f8ac2b_2.term = .yes ∧
      ((e.description check_9b9720f8ac2b_2.meaning = .yes ∧ e.usage check_9b9720f8ac2b_2.term = .no) ∨
       (e.description check_9b9720f8ac2b_2.meaning = .no ∧ e.usage check_9b9720f8ac2b_2.term = .yes)) :=
  conflict_iff check_9b9720f8ac2b_2 e
example : tests check_9b9720f8ac2b_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第四十三条（节选）　本条例所称征信业监督管理机构，是指中国人民银行及其派出机构。
本法规术语与完整定义的双向比对
-/
def check_6b9207781be9_43 : Rule :=
  ⟨"征信业监督管理机构", "中国人民银行及其派出机构"⟩
theorem rule_6b9207781be9_43 (e : Review) :
    assess check_6b9207781be9_43 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6b9207781be9_43.term = .yes ∧
      ((e.description check_6b9207781be9_43.meaning = .yes ∧ e.usage check_6b9207781be9_43.term = .no) ∨
       (e.description check_6b9207781be9_43.meaning = .no ∧ e.usage check_6b9207781be9_43.term = .yes)) :=
  conflict_iff check_6b9207781be9_43 e
example : tests check_6b9207781be9_43 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文节选
第三十九条（节选）　本条例所称再生水，是指污水经过处理，达到特定水质标准可以再次利用的水。
本法规术语与完整定义的双向比对
-/
def check_bc94d2a8ca32_39 : Rule :=
  ⟨"再生水", "污水经过处理，达到特定水质标准可以再次利用的水"⟩
theorem rule_bc94d2a8ca32_39 (e : Review) :
    assess check_bc94d2a8ca32_39 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bc94d2a8ca32_39.term = .yes ∧
      ((e.description check_bc94d2a8ca32_39.meaning = .yes ∧ e.usage check_bc94d2a8ca32_39.term = .no) ∨
       (e.description check_bc94d2a8ca32_39.meaning = .no ∧ e.usage check_bc94d2a8ca32_39.term = .yes)) :=
  conflict_iff check_bc94d2a8ca32_39 e
example : tests check_bc94d2a8ca32_39 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文节选
第三十条（节选）　本条例所称电力企业是指电网经营企业和供电企业。
本法规术语与完整定义的双向比对
-/
def check_a86c08691218_30 : Rule :=
  ⟨"电力企业", "电网经营企业和供电企业"⟩
theorem rule_a86c08691218_30 (e : Review) :
    assess check_a86c08691218_30 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a86c08691218_30.term = .yes ∧
      ((e.description check_a86c08691218_30.meaning = .yes ∧ e.usage check_a86c08691218_30.term = .no) ∨
       (e.description check_a86c08691218_30.meaning = .no ∧ e.usage check_a86c08691218_30.term = .yes)) :=
  conflict_iff check_a86c08691218_30 e
example : tests check_a86c08691218_30 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第六十条（节选）　本条例所称学校，是指普通中小学、特殊教育学校、中等职业学校、专门学校。
本法规术语与完整定义的双向比对
-/
def check_cfc90dae5a2f_60 : Rule :=
  ⟨"学校", "普通中小学、特殊教育学校、中等职业学校、专门学校"⟩
theorem rule_cfc90dae5a2f_60 (e : Review) :
    assess check_cfc90dae5a2f_60 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_cfc90dae5a2f_60.term = .yes ∧
      ((e.description check_cfc90dae5a2f_60.meaning = .yes ∧ e.usage check_cfc90dae5a2f_60.term = .no) ∨
       (e.description check_cfc90dae5a2f_60.meaning = .no ∧ e.usage check_cfc90dae5a2f_60.term = .yes)) :=
  conflict_iff check_cfc90dae5a2f_60 e
example : tests check_cfc90dae5a2f_60 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
