import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照办理责任，发挥指挥调度协调作用，及时办理辖区内的诉求。
乡镇和街道职责
-/
def check_1880feb9a82f_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照办理责任，发挥指挥调度协调作用，及时办理辖区内的诉求", false⟩
theorem rule_1880feb9a82f_5 (xs : List Entry) :
    review check_1880feb9a82f_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1880feb9a82f_5 x :=
  witness _ _
example : tests check_1880feb9a82f_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第十二条（节选）　各级人民政府应当鼓励、引导社会资本参与科技创新与成果转化，促进企业科技进步。
各级职责
-/
def check_e5b6c16f48c5_12 : Rule := ⟨.localLevels, "各级人民政府", "鼓励、引导社会资本参与科技创新与成果转化，促进企业科技进步", false⟩
theorem rule_e5b6c16f48c5_12 (xs : List Entry) :
    review check_e5b6c16f48c5_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e5b6c16f48c5_12 x :=
  witness _ _
example : tests check_e5b6c16f48c5_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第十九条（节选）　任何单位和个人不得侵占公共健身设施建设预留地或者改变其用途。
普遍禁止
-/
def check_3a09da08384f_19 : Rule := ⟨.publicActors, "任何单位和个人", "侵占公共健身设施建设预留地或者改变其用途", true⟩
theorem rule_3a09da08384f_19 (xs : List Entry) :
    review check_3a09da08384f_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a09da08384f_19 x :=
  witness _ _
example : tests check_3a09da08384f_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文节选
第十七条（节选）　村（居）民委员会应当将本辖区内所养犬只的品种、数量、狂犬病免疫等情况统一登记造册，向当地乡（镇）人民政府和公安机关备案。
村居委员会职责
-/
def check_95c68c1d4b17_17 : Rule := ⟨.committees, "村（居）民委员会", "将本辖区内所养犬只的品种、数量、狂犬病免疫等情况统一登记造册，向当地乡（镇）人民政府和公安机关备案", false⟩
theorem rule_95c68c1d4b17_17 (xs : List Entry) :
    review check_95c68c1d4b17_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95c68c1d4b17_17 x :=
  witness _ _
example : tests check_95c68c1d4b17_17 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文节选
第九条（节选）　各级人民政府应当落实环境卫生劳动定额和作业经费。
各级职责
-/
def check_2c9bd2872cb0_9 : Rule := ⟨.localLevels, "各级人民政府", "落实环境卫生劳动定额和作业经费", false⟩
theorem rule_2c9bd2872cb0_9 (xs : List Entry) :
    review check_2c9bd2872cb0_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2c9bd2872cb0_9 x :=
  witness _ _
example : tests check_2c9bd2872cb0_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文节选
第二十九条（节选）　任何单位和个人不得买卖、加工、随意弃置病死动物和病害动物产品。
普遍禁止
-/
def check_2c9bd2872cb0_29 : Rule := ⟨.publicActors, "任何单位和个人", "买卖、加工、随意弃置病死动物和病害动物产品", true⟩
theorem rule_2c9bd2872cb0_29 (xs : List Entry) :
    review check_2c9bd2872cb0_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2c9bd2872cb0_29 x :=
  witness _ _
example : tests check_2c9bd2872cb0_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第二十四条（节选）　任何单位或者个人不得擅自占用城市绿地。
普遍禁止
-/
def check_5a6112abb562_24 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自占用城市绿地", true⟩
theorem rule_5a6112abb562_24 (xs : List Entry) :
    review check_5a6112abb562_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5a6112abb562_24 x :=
  witness _ _
example : tests check_5a6112abb562_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文节选
第二十三条（节选）　任何单位和个人不得摊派、平调水利工程管理单位的财产。
普遍禁止
-/
def check_1e9999bb8be1_23 : Rule := ⟨.publicActors, "任何单位和个人", "摊派、平调水利工程管理单位的财产", true⟩
theorem rule_1e9999bb8be1_23 (xs : List Entry) :
    review check_1e9999bb8be1_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1e9999bb8be1_23 x :=
  witness _ _
example : tests check_1e9999bb8be1_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《唐山市消防车通道管理规定》
https://flk.npc.gov.cn/detail?id=ff808181915044450191691f07ce304b
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当建立消防安全组织，确定专人负责，将消防车通道纳入消防安全网格化管理，组织开展辖区内消防车通道安全检查，加强消防安全基础建设。
乡镇和街道职责
-/
def check_aabb976844c2_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立消防安全组织，确定专人负责，将消防车通道纳入消防安全网格化管理，组织开展辖区内消防车通道安全检查，加强消防安全基础建设", false⟩
theorem rule_aabb976844c2_3 (xs : List Entry) :
    review check_aabb976844c2_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aabb976844c2_3 x :=
  witness _ _
example : tests check_aabb976844c2_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《唐山市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
原文节选
第九条（节选）　村（居）民委员会应当健全下属公共卫生委员会，明确其成员职责分工，落实爱国卫生与健康促进具体工作。
村居委员会职责
-/
def check_7a147b275d23_9 : Rule := ⟨.committees, "村（居）民委员会", "健全下属公共卫生委员会，明确其成员职责分工，落实爱国卫生与健康促进具体工作", false⟩
theorem rule_7a147b275d23_9 (xs : List Entry) :
    review check_7a147b275d23_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7a147b275d23_9 x :=
  witness _ _
example : tests check_7a147b275d23_9 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第三条（节选）　乡镇人民政府和街道办事处应当明确履行生态环境保护职责的机构，根据实际工作需要配备生态环境保护工作人员和技术设备，落实生态环境保护相关规定。
乡镇和街道职责
-/
def check_f9474c35c808_3 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "明确履行生态环境保护职责的机构，根据实际工作需要配备生态环境保护工作人员和技术设备，落实生态环境保护相关规定", false⟩
theorem rule_f9474c35c808_3 (xs : List Entry) :
    review check_f9474c35c808_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9474c35c808_3 x :=
  witness _ _
example : tests check_f9474c35c808_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《唐山市节约用水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00698ae5214
原文节选
第四条（节选）　村民委员会、居民委员会应当在乡镇人民政府、街道办事处指导下开展节约用水工作，将节约用水行为规范纳入村规民约、居民公约。
村居委员会职责
-/
def check_70c5c3eef338_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "在乡镇人民政府、街道办事处指导下开展节约用水工作，将节约用水行为规范纳入村规民约、居民公约", false⟩
theorem rule_70c5c3eef338_4 (xs : List Entry) :
    review check_70c5c3eef338_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_70c5c3eef338_4 x :=
  witness _ _
example : tests check_70c5c3eef338_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当成立防灾减灾救灾委员会，统一领导、组织、协调本行政区域内的防灾减灾救灾工作，指导村（居）民委员会做好相关工作。
乡镇和街道职责
-/
def check_bd806be771ec_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "成立防灾减灾救灾委员会，统一领导、组织、协调本行政区域内的防灾减灾救灾工作，指导村（居）民委员会做好相关工作", false⟩
theorem rule_bd806be771ec_7 (xs : List Entry) :
    review check_bd806be771ec_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd806be771ec_7 x :=
  witness _ _
example : tests check_bd806be771ec_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第十三条（节选）　乡镇人民政府、街道办事处应当根据灾害情况，每年定期或者在灾害高发期来临前组织由重点村（居）民委员会有关人员参加的自然灾害实战演练。
乡镇和街道职责
-/
def check_bd806be771ec_13 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据灾害情况，每年定期或者在灾害高发期来临前组织由重点村（居）民委员会有关人员参加的自然灾害实战演练", false⟩
theorem rule_bd806be771ec_13 (xs : List Entry) :
    review check_bd806be771ec_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd806be771ec_13 x :=
  witness _ _
example : tests check_bd806be771ec_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第十八条（节选）　乡镇人民政府、街道办事处应当建立由基干民兵、辖区企业和其他应急力量组成的基层应急救援队伍。
乡镇和街道职责
-/
def check_bd806be771ec_18 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立由基干民兵、辖区企业和其他应急力量组成的基层应急救援队伍", false⟩
theorem rule_bd806be771ec_18 (xs : List Entry) :
    review check_bd806be771ec_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd806be771ec_18 x :=
  witness _ _
example : tests check_bd806be771ec_18 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第五条（节选）　乡镇人民政府和街道办事处应当确定专职或者兼职防震减灾助理员。
乡镇和街道职责
-/
def check_514c960d3cd1_5 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "确定专职或者兼职防震减灾助理员", false⟩
theorem rule_514c960d3cd1_5 (xs : List Entry) :
    review check_514c960d3cd1_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_514c960d3cd1_5 x :=
  witness _ _
example : tests check_514c960d3cd1_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第二十三条（节选）　乡镇人民政府、街道办事处应当组织村（居）民委员会开展日常巡查，发现问题及时采取措施并向有关主管部门报告。
乡镇和街道职责
-/
def check_481b91635ff2_23 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织村（居）民委员会开展日常巡查，发现问题及时采取措施并向有关主管部门报告", false⟩
theorem rule_481b91635ff2_23 (xs : List Entry) :
    review check_481b91635ff2_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_481b91635ff2_23 x :=
  witness _ _
example : tests check_481b91635ff2_23 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第二十四条（节选）　村（居）民委员会应当协助做好维护学校周围社会治安的工作。
村居委员会职责
-/
def check_81ba530044de_24 : Rule := ⟨.committees, "村（居）民委员会", "协助做好维护学校周围社会治安的工作", false⟩
theorem rule_81ba530044de_24 (xs : List Entry) :
    review check_81ba530044de_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81ba530044de_24 x :=
  witness _ _
example : tests check_81ba530044de_24 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《清东陵保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024eff1a130c
原文节选
第五条（节选）　任何单位或者个人不得损毁或者擅自移动保护范围和建设控制地带内设立的界桩及标志牌。
普遍禁止
-/
def check_6b15441ca0f6_5 : Rule := ⟨.publicActors, "任何单位或者个人", "损毁或者擅自移动保护范围和建设控制地带内设立的界桩及标志牌", true⟩
theorem rule_6b15441ca0f6_5 (xs : List Entry) :
    review check_6b15441ca0f6_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b15441ca0f6_5 x :=
  witness _ _
example : tests check_6b15441ca0f6_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
