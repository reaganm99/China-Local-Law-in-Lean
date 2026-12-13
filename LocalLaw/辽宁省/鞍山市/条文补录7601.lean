import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第三十八条（节选）　地方性法规草案与市人民代表大会及其常务委员会制定的其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_f9df89fcc933_38 : Rule :=
  ⟨"地方性法规草案与市人民代表大会及其常务委员会制定的其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_f9df89fcc933_38 (e : Evidence) :
    review check_f9df89fcc933_38 e = .fulfilled ∨ review check_f9df89fcc933_38 e = .exercised ∨
      review check_f9df89fcc933_38 e = .prohibited ↔ occurred check_f9df89fcc933_38 e :=
  event_iff check_f9df89fcc933_38 e
example : tests check_f9df89fcc933_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第三十三条（节选）　市管理中心应当督促单位建立健全住房公积金制度，
正向行为及其限定核对
-/
def check_ed219cc9e0fa_33 : Rule :=
  ⟨"市管理中心", .duty, none, "督促", "单位建立健全住房公积金制度"⟩
theorem rule_ed219cc9e0fa_33 (e : Evidence) :
    review check_ed219cc9e0fa_33 e = .fulfilled ∨ review check_ed219cc9e0fa_33 e = .exercised ∨
      review check_ed219cc9e0fa_33 e = .prohibited ↔ occurred check_ed219cc9e0fa_33 e :=
  event_iff check_ed219cc9e0fa_33 e
example : tests check_ed219cc9e0fa_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文节选
第四条（节选）　地方铁路发展建设规划应当纳入国土空间规划。
正向行为及其限定核对
-/
def check_cb0a7a86f671_4 : Rule :=
  ⟨"地方铁路发展建设规划", .duty, none, "纳入", "国土空间规划"⟩
theorem rule_cb0a7a86f671_4 (e : Evidence) :
    review check_cb0a7a86f671_4 e = .fulfilled ∨ review check_cb0a7a86f671_4 e = .exercised ∨
      review check_cb0a7a86f671_4 e = .prohibited ↔ occurred check_cb0a7a86f671_4 e :=
  event_iff check_cb0a7a86f671_4 e
example : tests check_cb0a7a86f671_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文节选
第十七条（节选）　在地方铁路线路安全保护区内建造建筑物、构筑物等设施，取土、挖砂、挖沟、采空作业或者堆放、悬挂物品，应当征得地方铁路产权单位或者使用单位同意并签订安全协议，
正向行为及其限定核对
-/
def check_cb0a7a86f671_17 : Rule :=
  ⟨"在地方铁路线路安全保护区内建造建筑物、构筑物等设施，取土、挖砂、挖沟、采空作业或者堆放、悬挂物品，", .duty, none, "征得", "地方铁路产权单位或者使用单位同意并签订安全协议"⟩
theorem rule_cb0a7a86f671_17 (e : Evidence) :
    review check_cb0a7a86f671_17 e = .fulfilled ∨ review check_cb0a7a86f671_17 e = .exercised ∨
      review check_cb0a7a86f671_17 e = .prohibited ↔ occurred check_cb0a7a86f671_17 e :=
  event_iff check_cb0a7a86f671_17 e
example : tests check_cb0a7a86f671_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第七条（节选）　城市建筑物和各类设施应当保持整洁完好，
正向行为及其限定核对
-/
def check_04c0d6be4552_7 : Rule :=
  ⟨"城市建筑物和各类设施", .duty, none, "保持", "整洁完好"⟩
theorem rule_04c0d6be4552_7 (e : Evidence) :
    review check_04c0d6be4552_7 e = .fulfilled ∨ review check_04c0d6be4552_7 e = .exercised ∨
      review check_04c0d6be4552_7 e = .prohibited ↔ occurred check_04c0d6be4552_7 e :=
  event_iff check_04c0d6be4552_7 e
example : tests check_04c0d6be4552_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第二十条（节选）　工业遗产保护责任人应当设置专门部门或者指定专人监测遗产的保存状况，
正向行为及其限定核对
-/
def check_217b2e9e0490_20 : Rule :=
  ⟨"工业遗产保护责任人", .duty, none, "设置", "专门部门或者指定专人监测遗产的保存状况"⟩
theorem rule_217b2e9e0490_20 (e : Evidence) :
    review check_217b2e9e0490_20 e = .fulfilled ∨ review check_217b2e9e0490_20 e = .exercised ∨
      review check_217b2e9e0490_20 e = .prohibited ↔ occurred check_217b2e9e0490_20 e :=
  event_iff check_217b2e9e0490_20 e
example : tests check_217b2e9e0490_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第七条（节选）　全社会应当尊重支持志愿服务组织和志愿者的工作，
正向行为及其限定核对
-/
def check_984b0df7da74_7 : Rule :=
  ⟨"全社会", .duty, none, "尊重", "支持志愿服务组织和志愿者的工作"⟩
theorem rule_984b0df7da74_7 (e : Evidence) :
    review check_984b0df7da74_7 e = .fulfilled ∨ review check_984b0df7da74_7 e = .exercised ∨
      review check_984b0df7da74_7 e = .prohibited ↔ occurred check_984b0df7da74_7 e :=
  event_iff check_984b0df7da74_7 e
example : tests check_984b0df7da74_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第二十条（节选）　市、县（市）区科学技术行政部门应当建设社会化、专业化和网络化的技术交易服务体系，
正向行为及其限定核对
-/
def check_2b88db53c693_20 : Rule :=
  ⟨"市、县（市）区科学技术行政部门", .duty, none, "建设", "社会化、专业化和网络化的技术交易服务体系"⟩
theorem rule_2b88db53c693_20 (e : Evidence) :
    review check_2b88db53c693_20 e = .fulfilled ∨ review check_2b88db53c693_20 e = .exercised ∨
      review check_2b88db53c693_20 e = .prohibited ↔ occurred check_2b88db53c693_20 e :=
  event_iff check_2b88db53c693_20 e
example : tests check_2b88db53c693_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第二十五条（节选）　对消化吸收先进技术再创新的、符合市科技计划立项条件的项目，市、县（市）区人民政府应当给予引导性资金支持。
正向行为及其限定核对
-/
def check_2b88db53c693_25 : Rule :=
  ⟨"对消化吸收先进技术再创新的、符合市科技计划立项条件的项目，市、县（市）区人民政府", .duty, none, "给予", "引导性资金支持"⟩
theorem rule_2b88db53c693_25 (e : Evidence) :
    review check_2b88db53c693_25 e = .fulfilled ∨ review check_2b88db53c693_25 e = .exercised ∨
      review check_2b88db53c693_25 e = .prohibited ↔ occurred check_2b88db53c693_25 e :=
  event_iff check_2b88db53c693_25 e
example : tests check_2b88db53c693_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第八条（节选）　机关、团体、企业事业单位、其他组织和公民，应当结合自身实际积极支持和参与文明行为促进工作。
正向行为及其限定核对
-/
def check_b1296230f444_8 : Rule :=
  ⟨"机关、团体、企业事业单位、其他组织和公民，", .duty, none, "结合", "自身实际积极支持和参与文明行为促进工作"⟩
theorem rule_b1296230f444_8 (e : Evidence) :
    review check_b1296230f444_8 e = .fulfilled ∨ review check_b1296230f444_8 e = .exercised ∨
      review check_b1296230f444_8 e = .prohibited ↔ occurred check_b1296230f444_8 e :=
  event_iff check_b1296230f444_8 e
example : tests check_b1296230f444_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第三十七条（节选）　报刊、广播、电视、网络等新闻媒体应当宣传文明行为促进工作，
正向行为及其限定核对
-/
def check_b1296230f444_37 : Rule :=
  ⟨"报刊、广播、电视、网络等新闻媒体", .duty, none, "宣传", "文明行为促进工作"⟩
theorem rule_b1296230f444_37 (e : Evidence) :
    review check_b1296230f444_37 e = .fulfilled ∨ review check_b1296230f444_37 e = .exercised ∨
      review check_b1296230f444_37 e = .prohibited ↔ occurred check_b1296230f444_37 e :=
  event_iff check_b1296230f444_37 e
example : tests check_b1296230f444_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第十八条（节选）　开采矿产资源，采矿权人应当加强对矿产资源储量的动用、消耗、损失的管理，
正向行为及其限定核对
-/
def check_4e0bb8463de4_18 : Rule :=
  ⟨"开采矿产资源，采矿权人", .duty, none, "加强", "对矿产资源储量的动用、消耗、损失的管理"⟩
theorem rule_4e0bb8463de4_18 (e : Evidence) :
    review check_4e0bb8463de4_18 e = .fulfilled ∨ review check_4e0bb8463de4_18 e = .exercised ∨
      review check_4e0bb8463de4_18 e = .prohibited ↔ occurred check_4e0bb8463de4_18 e :=
  event_iff check_4e0bb8463de4_18 e
example : tests check_4e0bb8463de4_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文节选
第十七条（节选）　基金的使用应当符合《矿山地质环境保护与土地复垦方案》确定的支出方向。
正向行为及其限定核对
-/
def check_cab53316512f_17 : Rule :=
  ⟨"基金的使用", .duty, none, "符合", "《矿山地质环境保护与土地复垦方案》确定的支出方向"⟩
theorem rule_cab53316512f_17 (e : Evidence) :
    review check_cab53316512f_17 e = .fulfilled ∨ review check_cab53316512f_17 e = .exercised ∨
      review check_cab53316512f_17 e = .prohibited ↔ occurred check_cab53316512f_17 e :=
  event_iff check_cab53316512f_17 e
example : tests check_cab53316512f_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文节选
第二十二条（节选）　矿山地质环境治理恢复工作应当保证地质环境稳定，
正向行为及其限定核对
-/
def check_cab53316512f_22 : Rule :=
  ⟨"矿山地质环境治理恢复工作", .duty, none, "保证", "地质环境稳定"⟩
theorem rule_cab53316512f_22 (e : Evidence) :
    review check_cab53316512f_22 e = .fulfilled ∨ review check_cab53316512f_22 e = .exercised ∨
      review check_cab53316512f_22 e = .prohibited ↔ occurred check_cab53316512f_22 e :=
  event_iff check_cab53316512f_22 e
example : tests check_cab53316512f_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文节选
第二十六条（节选）　政府投资的矿山地质环境治理恢复项目竣工后，负责组织实施矿山地质环境治理恢复项目的自然资源主管部门应当进行初步验收，
正向行为及其限定核对
-/
def check_cab53316512f_26 : Rule :=
  ⟨"政府投资的矿山地质环境治理恢复项目竣工后，负责组织实施矿山地质环境治理恢复项目的自然资源主管部门", .duty, none, "进行", "初步验收"⟩
theorem rule_cab53316512f_26 (e : Evidence) :
    review check_cab53316512f_26 e = .fulfilled ∨ review check_cab53316512f_26 e = .exercised ∨
      review check_cab53316512f_26 e = .prohibited ↔ occurred check_cab53316512f_26 e :=
  event_iff check_cab53316512f_26 e
example : tests check_cab53316512f_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第二十二条（节选）　经营洗浴、水上娱乐和健身、洗车等耗水量高的企业，必须安装节约用水设施或者采用符合国家规定的节约用水工艺，
正向行为及其限定核对
-/
def check_28f13bc2917b_22 : Rule :=
  ⟨"经营洗浴、水上娱乐和健身、洗车等耗水量高的企业，", .duty, none, "安装", "节约用水设施或者采用符合国家规定的节约用水工艺"⟩
theorem rule_28f13bc2917b_22 (e : Evidence) :
    review check_28f13bc2917b_22 e = .fulfilled ∨ review check_28f13bc2917b_22 e = .exercised ∨
      review check_28f13bc2917b_22 e = .prohibited ↔ occurred check_28f13bc2917b_22 e :=
  event_iff check_28f13bc2917b_22 e
example : tests check_28f13bc2917b_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
