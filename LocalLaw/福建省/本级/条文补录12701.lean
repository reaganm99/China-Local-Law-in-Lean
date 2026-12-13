import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《福建省乡镇人民代表大会主席团工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff1c364056
原文节选
第九条（节选）　本规定所称乡镇是指乡、民族乡、镇。
本法规术语与完整定义的双向比对
-/
def check_69dc0f3d9009_9 : Rule :=
  ⟨"乡镇", "乡、民族乡、镇"⟩
theorem rule_69dc0f3d9009_9 (e : Review) :
    assess check_69dc0f3d9009_9 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_69dc0f3d9009_9.term = .yes ∧
      ((e.description check_69dc0f3d9009_9.meaning = .yes ∧ e.usage check_69dc0f3d9009_9.term = .no) ∨
       (e.description check_69dc0f3d9009_9.meaning = .no ∧ e.usage check_69dc0f3d9009_9.term = .yes)) :=
  conflict_iff check_69dc0f3d9009_9 e
example : tests check_69dc0f3d9009_9 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第三条（节选）　本条例所称人力资源市场，是指人力资源的供给方与需求方通过市场机制实现人力资源交流配置，以及人力资源服务机构为供需双方提供相关服务行为的总称。
本法规术语与完整定义的双向比对
-/
def check_863a85107256_3 : Rule :=
  ⟨"人力资源市场", "人力资源的供给方与需求方通过市场机制实现人力资源交流配置，以及人力资源服务机构为供需双方提供相关服务行为的总称"⟩
theorem rule_863a85107256_3 (e : Review) :
    assess check_863a85107256_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_863a85107256_3.term = .yes ∧
      ((e.description check_863a85107256_3.meaning = .yes ∧ e.usage check_863a85107256_3.term = .no) ∨
       (e.description check_863a85107256_3.meaning = .no ∧ e.usage check_863a85107256_3.term = .yes)) :=
  conflict_iff check_863a85107256_3 e
example : tests check_863a85107256_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第二条（节选）　本条例所称中小企业，是指在本省行政区域内依法设立的、符合国家中小企业划分标准的中型、小型和微型企业。
本法规术语与完整定义的双向比对
-/
def check_26a4d8af53d9_2 : Rule :=
  ⟨"中小企业", "在本省行政区域内依法设立的、符合国家中小企业划分标准的中型、小型和微型企业"⟩
theorem rule_26a4d8af53d9_2 (e : Review) :
    assess check_26a4d8af53d9_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_26a4d8af53d9_2.term = .yes ∧
      ((e.description check_26a4d8af53d9_2.meaning = .yes ∧ e.usage check_26a4d8af53d9_2.term = .no) ∨
       (e.description check_26a4d8af53d9_2.meaning = .no ∧ e.usage check_26a4d8af53d9_2.term = .yes)) :=
  conflict_iff check_26a4d8af53d9_2 e
example : tests check_26a4d8af53d9_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福建省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702c68b19146dc
原文节选
第二条（节选）　本条例所称革命老区，是指在中国共产党领导下，土地革命战争、抗日战争和解放战争时期在本省行政区域内建立和发展的革命根据地。
本法规术语与完整定义的双向比对
-/
def check_c2f246ebaae2_2 : Rule :=
  ⟨"革命老区", "在中国共产党领导下，土地革命战争、抗日战争和解放战争时期在本省行政区域内建立和发展的革命根据地"⟩
theorem rule_c2f246ebaae2_2 (e : Review) :
    assess check_c2f246ebaae2_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c2f246ebaae2_2.term = .yes ∧
      ((e.description check_c2f246ebaae2_2.meaning = .yes ∧ e.usage check_c2f246ebaae2_2.term = .no) ∨
       (e.description check_c2f246ebaae2_2.meaning = .no ∧ e.usage check_c2f246ebaae2_2.term = .yes)) :=
  conflict_iff check_c2f246ebaae2_2 e
example : tests check_c2f246ebaae2_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第三十三条（节选）　本条例所称公路路产是指公路、已征用的公路用地及公路附属设施。
本法规术语与完整定义的双向比对
-/
def check_aafcd7199ffd_33 : Rule :=
  ⟨"公路路产", "公路、已征用的公路用地及公路附属设施"⟩
theorem rule_aafcd7199ffd_33 (e : Review) :
    assess check_aafcd7199ffd_33 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_aafcd7199ffd_33.term = .yes ∧
      ((e.description check_aafcd7199ffd_33.meaning = .yes ∧ e.usage check_aafcd7199ffd_33.term = .no) ∨
       (e.description check_aafcd7199ffd_33.meaning = .no ∧ e.usage check_aafcd7199ffd_33.term = .yes)) :=
  conflict_iff check_aafcd7199ffd_33 e
example : tests check_aafcd7199ffd_33 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第三条（节选）　本条例所称城市园林绿化，是指城市园林绿地、树木花草和园林设施。
本法规术语与完整定义的双向比对
-/
def check_437065f75dd8_3 : Rule :=
  ⟨"城市园林绿化", "城市园林绿地、树木花草和园林设施"⟩
theorem rule_437065f75dd8_3 (e : Review) :
    assess check_437065f75dd8_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_437065f75dd8_3.term = .yes ∧
      ((e.description check_437065f75dd8_3.meaning = .yes ∧ e.usage check_437065f75dd8_3.term = .no) ∨
       (e.description check_437065f75dd8_3.meaning = .no ∧ e.usage check_437065f75dd8_3.term = .yes)) :=
  conflict_iff check_437065f75dd8_3 e
example : tests check_437065f75dd8_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文节选
第二条（节选）　本条例所称房屋产权，是指房屋所有权以及由房屋所有权而设定的抵押、典当、租赁等其他权利。
本法规术语与完整定义的双向比对
-/
def check_ce545c71258e_2 : Rule :=
  ⟨"房屋产权", "房屋所有权以及由房屋所有权而设定的抵押、典当、租赁等其他权利"⟩
theorem rule_ce545c71258e_2 (e : Review) :
    assess check_ce545c71258e_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ce545c71258e_2.term = .yes ∧
      ((e.description check_ce545c71258e_2.meaning = .yes ∧ e.usage check_ce545c71258e_2.term = .no) ∨
       (e.description check_ce545c71258e_2.meaning = .no ∧ e.usage check_ce545c71258e_2.term = .yes)) :=
  conflict_iff check_ce545c71258e_2 e
example : tests check_ce545c71258e_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福建省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128631cca2229
原文节选
第二条（节选）　本条例所称的外商投资企业，是指中外合资、中外合作经营企业和外资企业。
本法规术语与完整定义的双向比对
-/
def check_397580c0f0a6_2 : Rule :=
  ⟨"外商投资企业", "中外合资、中外合作经营企业和外资企业"⟩
theorem rule_397580c0f0a6_2 (e : Review) :
    assess check_397580c0f0a6_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_397580c0f0a6_2.term = .yes ∧
      ((e.description check_397580c0f0a6_2.meaning = .yes ∧ e.usage check_397580c0f0a6_2.term = .no) ∨
       (e.description check_397580c0f0a6_2.meaning = .no ∧ e.usage check_397580c0f0a6_2.term = .yes)) :=
  conflict_iff check_397580c0f0a6_2 e
example : tests check_397580c0f0a6_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第四十五条（节选）　本条例所称学校，是指幼儿园、普通中小学、中等职业学校、特殊教育学校。
本法规术语与完整定义的双向比对
-/
def check_a6192947366f_45 : Rule :=
  ⟨"学校", "幼儿园、普通中小学、中等职业学校、特殊教育学校"⟩
theorem rule_a6192947366f_45 (e : Review) :
    assess check_a6192947366f_45 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a6192947366f_45.term = .yes ∧
      ((e.description check_a6192947366f_45.meaning = .yes ∧ e.usage check_a6192947366f_45.term = .no) ∨
       (e.description check_a6192947366f_45.meaning = .no ∧ e.usage check_a6192947366f_45.term = .yes)) :=
  conflict_iff check_a6192947366f_45 e
example : tests check_a6192947366f_45 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文节选
第三十一条（节选）　本条例所称基层工会是指企业、机关事业单位、乡镇（街道）、村（居）、工业园区、社会组织等工会。
本法规术语与完整定义的双向比对
-/
def check_65c6174df4a3_31 : Rule :=
  ⟨"基层工会", "企业、机关事业单位、乡镇（街道）、村（居）、工业园区、社会组织等工会"⟩
theorem rule_65c6174df4a3_31 (e : Review) :
    assess check_65c6174df4a3_31 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_65c6174df4a3_31.term = .yes ∧
      ((e.description check_65c6174df4a3_31.meaning = .yes ∧ e.usage check_65c6174df4a3_31.term = .no) ∨
       (e.description check_65c6174df4a3_31.meaning = .no ∧ e.usage check_65c6174df4a3_31.term = .yes)) :=
  conflict_iff check_65c6174df4a3_31 e
example : tests check_65c6174df4a3_31 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第二条（节选）　本条例所称村镇是指村庄和集镇。
本法规术语与完整定义的双向比对
-/
def check_75a7ddc08d4e_2 : Rule :=
  ⟨"村镇", "村庄和集镇"⟩
theorem rule_75a7ddc08d4e_2 (e : Review) :
    assess check_75a7ddc08d4e_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_75a7ddc08d4e_2.term = .yes ∧
      ((e.description check_75a7ddc08d4e_2.meaning = .yes ∧ e.usage check_75a7ddc08d4e_2.term = .no) ∨
       (e.description check_75a7ddc08d4e_2.meaning = .no ∧ e.usage check_75a7ddc08d4e_2.term = .yes)) :=
  conflict_iff check_75a7ddc08d4e_2 e
example : tests check_75a7ddc08d4e_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第二条（节选）　本条例所称海域，是指毗邻本省陆地的平均大潮高潮时水陆分界痕迹线向海一侧的内水和领海的水面、水体、海床和底土。
本法规术语与完整定义的双向比对
-/
def check_5d90097a694d_2 : Rule :=
  ⟨"海域", "毗邻本省陆地的平均大潮高潮时水陆分界痕迹线向海一侧的内水和领海的水面、水体、海床和底土"⟩
theorem rule_5d90097a694d_2 (e : Review) :
    assess check_5d90097a694d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5d90097a694d_2.term = .yes ∧
      ((e.description check_5d90097a694d_2.meaning = .yes ∧ e.usage check_5d90097a694d_2.term = .no) ∨
       (e.description check_5d90097a694d_2.meaning = .no ∧ e.usage check_5d90097a694d_2.term = .yes)) :=
  conflict_iff check_5d90097a694d_2 e
example : tests check_5d90097a694d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第二条（节选）　本条例所称渔港是指专门为渔业生产服务和供渔业船舶停泊、避风、装卸渔获物、补充渔需物资的人工港口或者自然港湾，包括综合性港口中渔业专用码头、渔业专用的水域和渔船专用的锚地。
本法规术语与完整定义的双向比对
-/
def check_e15f6fdb746a_2 : Rule :=
  ⟨"渔港", "专门为渔业生产服务和供渔业船舶停泊、避风、装卸渔获物、补充渔需物资的人工港口或者自然港湾，包括综合性港口中渔业专用码头、渔业专用的水域和渔船专用的锚地"⟩
theorem rule_e15f6fdb746a_2 (e : Review) :
    assess check_e15f6fdb746a_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e15f6fdb746a_2.term = .yes ∧
      ((e.description check_e15f6fdb746a_2.meaning = .yes ∧ e.usage check_e15f6fdb746a_2.term = .no) ∨
       (e.description check_e15f6fdb746a_2.meaning = .no ∧ e.usage check_e15f6fdb746a_2.term = .yes)) :=
  conflict_iff check_e15f6fdb746a_2 e
example : tests check_e15f6fdb746a_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第六十一条（节选）　本条例所称行政执法监督机关是指有权开展行政执法监督工作的县级以上地方人民政府和本系统上级行政执法机关。
本法规术语与完整定义的双向比对
-/
def check_10af3cef6da8_61 : Rule :=
  ⟨"行政执法监督机关", "有权开展行政执法监督工作的县级以上地方人民政府和本系统上级行政执法机关"⟩
theorem rule_10af3cef6da8_61 (e : Review) :
    assess check_10af3cef6da8_61 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_10af3cef6da8_61.term = .yes ∧
      ((e.description check_10af3cef6da8_61.meaning = .yes ∧ e.usage check_10af3cef6da8_61.term = .no) ∨
       (e.description check_10af3cef6da8_61.meaning = .no ∧ e.usage check_10af3cef6da8_61.term = .yes)) :=
  conflict_iff check_10af3cef6da8_61 e
example : tests check_10af3cef6da8_61 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第三十四条（节选）　本条例所称的捐献人近亲属是指捐献人的配偶、父母、子女、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女。
本法规术语与完整定义的双向比对
-/
def check_4c08378a8bc7_34 : Rule :=
  ⟨"捐献人近亲属", "捐献人的配偶、父母、子女、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女"⟩
theorem rule_4c08378a8bc7_34 (e : Review) :
    assess check_4c08378a8bc7_34 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4c08378a8bc7_34.term = .yes ∧
      ((e.description check_4c08378a8bc7_34.meaning = .yes ∧ e.usage check_4c08378a8bc7_34.term = .no) ∨
       (e.description check_4c08378a8bc7_34.meaning = .no ∧ e.usage check_4c08378a8bc7_34.term = .yes)) :=
  conflict_iff check_4c08378a8bc7_34 e
example : tests check_4c08378a8bc7_34 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
