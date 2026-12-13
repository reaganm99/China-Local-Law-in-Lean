import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第三十四条（节选）　首席协商代表可由上级企业代表组织指派企业协商代表担任。
明列经办方与办理记录
-/
def check_872e9c994410_34 : Rule :=
  ⟨"首席协商代表可", "上级企业代表", .listed, "组织指派企业协商代表担任"⟩
theorem rule_872e9c994410_34 (e : Evidence) :
    recorded check_872e9c994410_34 e = true ↔ e.inScope check_872e9c994410_34.context = true ∧
      e.sameMatter = true ∧ required check_872e9c994410_34 e :=
  recorded_iff check_872e9c994410_34 e
example : tests check_872e9c994410_34 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第三十九条（节选）　当选代表名单由选举委员会予以公布。
明列经办方与办理记录
-/
def check_d2e74a1f21c2_39 : Rule :=
  ⟨"当选代表名单", "选举委员会", .listed, "予以公布"⟩
theorem rule_d2e74a1f21c2_39 (e : Evidence) :
    recorded check_d2e74a1f21c2_39 e = true ↔ e.inScope check_d2e74a1f21c2_39.context = true ∧
      e.sameMatter = true ∧ required check_d2e74a1f21c2_39 e :=
  recorded_iff check_d2e74a1f21c2_39 e
example : tests check_d2e74a1f21c2_39 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第四十条（节选）　违反本条例规定，建设项目附属的绿化工程设计方案，未经批准或者未按照批准的设计方案施工的，由城镇绿化行政主管部门责令停止施工、限期改正或者采取其他补救措施。
明列经办方与办理记录
-/
def check_6dc80aa549da_40 : Rule :=
  ⟨"违反本条例规定，建设项目附属的绿化工程设计方案，未经批准或者未按照批准的设计方案施工的，", "城镇绿化行政主管部门", .listed, "责令停止施工、限期改正或者采取其他补救措施"⟩
theorem rule_6dc80aa549da_40 (e : Evidence) :
    recorded check_6dc80aa549da_40 e = true ↔ e.inScope check_6dc80aa549da_40.context = true ∧
      e.sameMatter = true ∧ required check_6dc80aa549da_40 e :=
  recorded_iff check_6dc80aa549da_40 e
example : tests check_6dc80aa549da_40 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第十二条（节选）　农民技术员经过考核符合条件的，按照有关规定授予相应的技术职称，并由农业技术推广行政主管部门发给相应的技术资格证书。
明列经办方与办理记录
-/
def check_32defba479e6_12 : Rule :=
  ⟨"农民技术员经过考核符合条件的，按照有关规定授予相应的技术职称，并", "农业技术推广行政主管部门", .listed, "发给相应的技术资格证书"⟩
theorem rule_32defba479e6_12 (e : Evidence) :
    recorded check_32defba479e6_12 e = true ↔ e.inScope check_32defba479e6_12.context = true ∧
      e.sameMatter = true ∧ required check_32defba479e6_12 e :=
  recorded_iff check_32defba479e6_12 e
example : tests check_32defba479e6_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第三十条（节选）　在城市、镇规划区内的建设项目，建设单位或者个人在依法办理施工许可手续后，应当按建设工程规划许可证要求，由具有相应测绘资质的单位进行放线，并报城乡规划主管部门或者省人民政府确定的镇人民政府验线。
明列经办方与办理记录
-/
def check_13dc0411ae5a_30 : Rule :=
  ⟨"在城市、镇规划区内的建设项目，建设单位或者个人在依法办理施工许可手续后，应当按建设工程规划许可证要求，", "具有相应测绘资质的单位", .listed, "进行放线，并报城乡规划主管部门或者省人民政府确定的镇人民政府验线"⟩
theorem rule_13dc0411ae5a_30 (e : Evidence) :
    recorded check_13dc0411ae5a_30 e = true ↔ e.inScope check_13dc0411ae5a_30.context = true ∧
      e.sameMatter = true ∧ required check_13dc0411ae5a_30 e :=
  recorded_iff check_13dc0411ae5a_30 e
example : tests check_13dc0411ae5a_30 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
原文节选
第二十二条（节选）　居民委员会换届选举工作，在不设区的市、市辖区人民政府的派出机关的指导下，由居民小组推荐代表组成的选举委员会主持。
明列经办方与办理记录
-/
def check_db8fea1af39f_22 : Rule :=
  ⟨"居民委员会换届选举工作，在不设区的市、市辖区人民政府的派出机关的指导下，", "居民小组", .listed, "推荐代表组成的选举委员会主持"⟩
theorem rule_db8fea1af39f_22 (e : Evidence) :
    recorded check_db8fea1af39f_22 e = true ↔ e.inScope check_db8fea1af39f_22.context = true ∧
      e.sameMatter = true ∧ required check_db8fea1af39f_22 e :=
  recorded_iff check_db8fea1af39f_22 e
example : tests check_db8fea1af39f_22 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《辽宁省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e474f2f2ce4
原文节选
第八条（节选）　完成年度献血计划的单位，由卫生行政部门发给（完成年度献血计划证书）。
明列经办方与办理记录
-/
def check_cb6714bc0a13_8 : Rule :=
  ⟨"完成年度献血计划的单位，", "卫生行政部门", .listed, "发给（完成年度献血计划证书）"⟩
theorem rule_cb6714bc0a13_8 (e : Evidence) :
    recorded check_cb6714bc0a13_8 e = true ↔ e.inScope check_cb6714bc0a13_8.context = true ∧
      e.sameMatter = true ∧ required check_cb6714bc0a13_8 e :=
  recorded_iff check_cb6714bc0a13_8 e
example : tests check_cb6714bc0a13_8 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第十一条（节选）　江河规划治导线由县以上水行政主管部门按照第七条第一款规定权限拟定、报批。
明列经办方与办理记录
-/
def check_74cae7631d21_11 : Rule :=
  ⟨"江河规划治导线", "县以上水行政主管部门", .listed, "按照第七条第一款规定权限拟定、报批"⟩
theorem rule_74cae7631d21_11 (e : Evidence) :
    recorded check_74cae7631d21_11 e = true ↔ e.inScope check_74cae7631d21_11.context = true ∧
      e.sameMatter = true ∧ required check_74cae7631d21_11 e :=
  recorded_iff check_74cae7631d21_11 e
example : tests check_74cae7631d21_11 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第三十七条（节选）　村民委员会成员因居住变迁、工作变动或者其他原因要求辞去职务的，应当以书面形式向村民会议或者村民代表会议提出，由村民会议或者村民代表会议讨论决定。
备选经办方的同案记录
-/
def check_444f7ceef8f3_37 : Rule :=
  ⟨"村民委员会成员因居住变迁、工作变动或者其他原因要求辞去职务的，应当以书面形式向村民会议或者村民代表会议提出，", "村民会议", .either "村民代表会议", "讨论决定"⟩
theorem rule_444f7ceef8f3_37 (e : Evidence) :
    recorded check_444f7ceef8f3_37 e = true ↔ e.inScope check_444f7ceef8f3_37.context = true ∧
      e.sameMatter = true ∧ required check_444f7ceef8f3_37 e :=
  recorded_iff check_444f7ceef8f3_37 e
example : tests check_444f7ceef8f3_37 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

end LocalLaw.Supplement
