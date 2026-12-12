import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第二十二条（节选）　市和区（市）县渔业行政主管部门可以在鱼类重要的产卵场、越冬场、索饵场、洄游通道规定禁渔区域划段实行常年禁渔区，并设置禁渔标志。
许可条件与完整事项
-/
def check_10943c2a2fd2_22 : Rule := ⟨.may, none, some "市和区（市）县渔业行政主管部门", .none, "在鱼类重要的产卵场、越冬场、索饵场、洄游通道规定禁渔区域划段实行常年禁渔区，并设置禁渔标志"⟩
theorem rule_10943c2a2fd2_22 (e : Evidence) :
    review check_10943c2a2fd2_22 e = .allowed ↔ established check_10943c2a2fd2_22 e :=
  established_iff check_10943c2a2fd2_22 e
example : tests check_10943c2a2fd2_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文节选
第十条（节选）　市市场监管部门可以按照国家和本省相关规定，探索建立技术调查官制度，为专利纠纷处理和专利行政执法提供专业和技术支持。
许可条件与依据
-/
def check_44591fc634ca_10 : Rule := ⟨.may, none, some "市市场监管部门", .basis "按照国家和本省相关规定", "探索建立技术调查官制度，为专利纠纷处理和专利行政执法提供专业和技术支持"⟩
theorem rule_44591fc634ca_10 (e : Evidence) :
    review check_44591fc634ca_10 e = .allowed ↔ established check_44591fc634ca_10 e :=
  established_iff check_44591fc634ca_10 e
example : tests check_44591fc634ca_10 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第十九条（节选）　县（市、区）人民政府可以结合本地实际推动低空文化园区和飞行营地建设，完善相关设施布局，支持旅游经营者开发低空观光、低空飞行表演等旅游项目和产品。
许可条件与完整事项
-/
def check_81eb5e09953f_19 : Rule := ⟨.may, none, some "县（市、区）人民政府", .none, "结合本地实际推动低空文化园区和飞行营地建设，完善相关设施布局，支持旅游经营者开发低空观光、低空飞行表演等旅游项目和产品"⟩
theorem rule_81eb5e09953f_19 (e : Evidence) :
    review check_81eb5e09953f_19 e = .allowed ↔ established check_81eb5e09953f_19 e :=
  established_iff check_81eb5e09953f_19 e
example : tests check_81eb5e09953f_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第三十三条（节选）　市、区（市）县人民政府可以委托历史建筑保护实施单位，具体负责历史建筑的腾迁、收购、置换、整理、保护利用等工作。
许可条件与完整事项
-/
def check_25e98c4a04dc_33 : Rule := ⟨.may, none, some "市、区（市）县人民政府", .none, "委托历史建筑保护实施单位，具体负责历史建筑的腾迁、收购、置换、整理、保护利用等工作"⟩
theorem rule_25e98c4a04dc_33 (e : Evidence) :
    review check_25e98c4a04dc_33 e = .allowed ↔ established check_25e98c4a04dc_33 e :=
  established_iff check_25e98c4a04dc_33 e
example : tests check_25e98c4a04dc_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第十三条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市、自治州的人民代表大会及其常务委员会，建立区域协同立法工作机制，开展协同立法。
许可条件与完整事项
-/
def check_13842227fe27_13 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "与有关设区的市、自治州的人民代表大会及其常务委员会，建立区域协同立法工作机制，开展协同立法"⟩
theorem rule_13842227fe27_13 (e : Evidence) :
    review check_13842227fe27_13 e = .allowed ↔ established check_13842227fe27_13 e :=
  established_iff check_13842227fe27_13 e
example : tests check_13842227fe27_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第二十四条（节选）　县（市）城乡规划主管部门可以结合工作实际，依据市人民政府批准的规划管理技术规定制定县（市）的规划管理技术规定，经本级城乡规划委员会审议后报县（市）人民政府批准。
许可条件与依据
-/
def check_e8fa2328d344_24 : Rule := ⟨.may, none, some "县（市）城乡规划主管部门", .basis "结合工作实际", "依据市人民政府批准的规划管理技术规定制定县（市）的规划管理技术规定，经本级城乡规划委员会审议后报县（市）人民政府批准"⟩
theorem rule_e8fa2328d344_24 (e : Evidence) :
    review check_e8fa2328d344_24 e = .allowed ↔ established check_e8fa2328d344_24 e :=
  established_iff check_e8fa2328d344_24 e
example : tests check_e8fa2328d344_24 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第三十一条（节选）　城市更新以拆除新建和改建、扩建方式实施的，可以按照相应土地用途和利用情况，依法重新设定土地使用期限。
许可条件与依据
-/
def check_8b551e7085db_31 : Rule := ⟨.may, some "城市更新以拆除新建和改建、扩建方式实施的", none, .basis "按照相应土地用途和利用情况", "依法重新设定土地使用期限"⟩
theorem rule_8b551e7085db_31 (e : Evidence) :
    review check_8b551e7085db_31 e = .allowed ↔ established check_8b551e7085db_31 e :=
  established_iff check_8b551e7085db_31 e
example : tests check_8b551e7085db_31 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第十六条（节选）　市和区（市）县城市管理综合行政执法部门可以在特定区域派驻执法机构，具体负责该区域内的城市管理综合行政执法工作。
许可条件与完整事项
-/
def check_0828bd8d83dc_16 : Rule := ⟨.may, none, some "市和区（市）县城市管理综合行政执法部门", .none, "在特定区域派驻执法机构，具体负责该区域内的城市管理综合行政执法工作"⟩
theorem rule_0828bd8d83dc_16 (e : Evidence) :
    review check_0828bd8d83dc_16 e = .allowed ↔ established check_0828bd8d83dc_16 e :=
  established_iff check_0828bd8d83dc_16 e
example : tests check_0828bd8d83dc_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第二十八条（节选）　市人民政府可以根据大气环境质量状况，对高污染排放机动车实施区域限行措施。
许可条件与依据
-/
def check_e5d34c41c2db_28 : Rule := ⟨.may, none, some "市人民政府", .basis "根据大气环境质量状况", "对高污染排放机动车实施区域限行措施"⟩
theorem rule_e5d34c41c2db_28 (e : Evidence) :
    review check_e5d34c41c2db_28 e = .allowed ↔ established check_e5d34c41c2db_28 e :=
  established_iff check_e5d34c41c2db_28 e
example : tests check_e5d34c41c2db_28 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第十二条（节选）　属商住混合功能建筑物的，可以在符合法律、法规、户外广告设置规划规定和管理规约约定的前提下，利用经营性用房对应的外墙面设置户外广告。
许可条件与完整事项
-/
def check_1d3a7abe210d_12 : Rule := ⟨.may, some "属商住混合功能建筑物的", none, .none, "在符合法律、法规、户外广告设置规划规定和管理规约约定的前提下，利用经营性用房对应的外墙面设置户外广告"⟩
theorem rule_1d3a7abe210d_12 (e : Evidence) :
    review check_1d3a7abe210d_12 e = .allowed ↔ established check_1d3a7abe210d_12 e :=
  established_iff check_1d3a7abe210d_12 e
example : tests check_1d3a7abe210d_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第四十一条（节选）　科学技术研究开发机构、高等院校、企业及个人可以依法在国外投资，设立科研机构，进行技术研发、产品开发和市场开拓。
许可条件与完整事项
-/
def check_dc9e860d555c_41 : Rule := ⟨.may, none, some "科学技术研究开发机构、高等院校、企业及个人", .none, "依法在国外投资，设立科研机构，进行技术研发、产品开发和市场开拓"⟩
theorem rule_dc9e860d555c_41 (e : Evidence) :
    review check_dc9e860d555c_41 e = .allowed ↔ established check_dc9e860d555c_41 e :=
  established_iff check_dc9e860d555c_41 e
example : tests check_dc9e860d555c_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第五条（节选）　市和区（市）县人民政府可以结合辖区内绿色建筑发展实际，制定绿色建筑执行要求。
许可条件与依据
-/
def check_f0914e60044f_5 : Rule := ⟨.may, none, some "市和区（市）县人民政府", .basis "结合辖区内绿色建筑发展实际", "制定绿色建筑执行要求"⟩
theorem rule_f0914e60044f_5 (e : Evidence) :
    review check_f0914e60044f_5 e = .allowed ↔ established check_f0914e60044f_5 e :=
  established_iff check_f0914e60044f_5 e
example : tests check_f0914e60044f_5 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第八条（节选）　市和区（市）县人民政府可以按照国家、四川省和本市有关规定，对在绿色建筑发展中做出显著成绩的单位和个人给予表彰和奖励。
许可条件与依据
-/
def check_f0914e60044f_8 : Rule := ⟨.may, none, some "市和区（市）县人民政府", .basis "按照国家、四川省和本市有关规定", "对在绿色建筑发展中做出显著成绩的单位和个人给予表彰和奖励"⟩
theorem rule_f0914e60044f_8 (e : Evidence) :
    review check_f0914e60044f_8 e = .allowed ↔ established check_f0914e60044f_8 e :=
  established_iff check_f0914e60044f_8 e
example : tests check_f0914e60044f_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第十三条（节选）　查处机关可以利用卫星遥感监测、航拍、电子监控、录音录像、现场勘验等方式，调查、收集、固定违法建设有关证据。
许可条件与完整事项
-/
def check_f71d83d87f9e_13 : Rule := ⟨.may, none, some "查处机关", .none, "利用卫星遥感监测、航拍、电子监控、录音录像、现场勘验等方式，调查、收集、固定违法建设有关证据"⟩
theorem rule_f71d83d87f9e_13 (e : Evidence) :
    review check_f71d83d87f9e_13 e = .allowed ↔ established check_f71d83d87f9e_13 e :=
  established_iff check_f71d83d87f9e_13 e
example : tests check_f71d83d87f9e_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第二十五条（节选）　公告期满后仍无法确定当事人的，查处机关可以在公证机构办理证据保全手续后，依法予以处理。
许可条件与完整事项
-/
def check_f71d83d87f9e_25 : Rule := ⟨.may, some "公告期满后仍无法确定当事人的", some "查处机关", .none, "在公证机构办理证据保全手续后，依法予以处理"⟩
theorem rule_f71d83d87f9e_25 (e : Evidence) :
    review check_f71d83d87f9e_25 e = .allowed ↔ established check_f71d83d87f9e_25 e :=
  established_iff check_f71d83d87f9e_25 e
example : tests check_f71d83d87f9e_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第三十条（节选）　区（市）县人民政府及其有关部门可以结合城乡环境治理、景观打造提升等举措，根据城乡规划做好违法建设拆除后土地、屋顶的综合利用和城乡环境绿化、美化工作。
许可条件与完整事项
-/
def check_f71d83d87f9e_30 : Rule := ⟨.may, none, some "区（市）县人民政府及其有关部门", .none, "结合城乡环境治理、景观打造提升等举措，根据城乡规划做好违法建设拆除后土地、屋顶的综合利用和城乡环境绿化、美化工作"⟩
theorem rule_f71d83d87f9e_30 (e : Evidence) :
    review check_f71d83d87f9e_30 e = .allowed ↔ established check_f71d83d87f9e_30 e :=
  established_iff check_f71d83d87f9e_30 e
example : tests check_f71d83d87f9e_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第十五条（节选）　区（市）县人民政府可以结合本地实际，适当拓宽渠道保护范围。
许可条件与依据
-/
def check_54ccddac04ca_15 : Rule := ⟨.may, none, some "区（市）县人民政府", .basis "结合本地实际", "适当拓宽渠道保护范围"⟩
theorem rule_54ccddac04ca_15 (e : Evidence) :
    review check_54ccddac04ca_15 e = .allowed ↔ established check_54ccddac04ca_15 e :=
  established_iff check_54ccddac04ca_15 e
example : tests check_54ccddac04ca_15 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
