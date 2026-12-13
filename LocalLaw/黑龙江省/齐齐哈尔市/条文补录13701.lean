import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《齐齐哈尔市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818aabe5969
原文节选
第十五条（节选）　违反本条例规定，在中小学校用地兴建与教学无关的建筑物、构筑物以及其他设施的，由市、县（市）规划行政管理部门依法责令停止建设、限期拆除或者收缴用于教育，由教育行政管理部门会同相关部门对主要负责人和相关责任人给予行政处分。
责令事项及前提核对
-/
def check_926f2a0c6d85_15 : Rule :=
  ⟨"违反本条例规定，在中小学校用地兴建与教学无关的建筑物、构筑物以及其他设施的", "由市、县（市）规划行政管理部门依法责令停止建设、限期拆除或者收缴用于教育，由教育行政管理部门会同相关部门对主要负责人和相关责任人给予行政处分", .rectify⟩
theorem rule_926f2a0c6d85_15 (e : Evidence) :
    inspectCase check_926f2a0c6d85_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_926f2a0c6d85_15.situation = .yes ∧ e.responseScope check_926f2a0c6d85_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_926f2a0c6d85_15.branch e = .yes ∧
    e.record check_926f2a0c6d85_15.branch check_926f2a0c6d85_15.response = .yes :=
  documented_iff check_926f2a0c6d85_15 e
example : tests check_926f2a0c6d85_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第三十八条（节选）　截留、挪用农业技术推广资金或者侵占农业技术推广机构财产的，由市、县（市）区人民政府或者有关部门责令限期返还，对直接责任人和相关责任人依法给予处分。
责令事项及前提核对
-/
def check_d819d76c342a_38 : Rule :=
  ⟨"截留、挪用农业技术推广资金或者侵占农业技术推广机构财产的", "由市、县（市）区人民政府或者有关部门责令限期返还，对直接责任人和相关责任人依法给予处分", .rectify⟩
theorem rule_d819d76c342a_38 (e : Evidence) :
    inspectCase check_d819d76c342a_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d819d76c342a_38.situation = .yes ∧ e.responseScope check_d819d76c342a_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d819d76c342a_38.branch e = .yes ∧
    e.record check_d819d76c342a_38.branch check_d819d76c342a_38.response = .yes :=
  documented_iff check_d819d76c342a_38 e
example : tests check_d819d76c342a_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第四十九条（节选）　违反本条例其他规定的，由有关行政主管部门依照有关法律、法规的规定予以处罚。
处罚条件及认定核对
-/
def check_7677cf8e5ebb_49 : Rule :=
  ⟨"违反本条例其他规定的", "由有关行政主管部门依照有关法律、法规的规定予以处罚", .impose⟩
theorem rule_7677cf8e5ebb_49 (e : Evidence) :
    inspectCase check_7677cf8e5ebb_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7677cf8e5ebb_49.situation = .yes ∧ e.responseScope check_7677cf8e5ebb_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7677cf8e5ebb_49.branch e = .yes ∧
    e.record check_7677cf8e5ebb_49.branch check_7677cf8e5ebb_49.response = .yes :=
  documented_iff check_7677cf8e5ebb_49 e
example : tests check_7677cf8e5ebb_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第六十条（节选）　本章规定由城乡规划行政主管部门负责处理的违法行为，依法实行相对集中行政处罚权管理的行政区域，由实行相对集中行政处罚权管理确定的机构处理；未实行相对集中行政处罚权管理的行政区域，由市、县（市）人民政府职能划分确定的机构处理。
处罚条件及认定核对
-/
def check_50564963874a_60 : Rule :=
  ⟨"本章规定由城乡规划行政主管部门负责处理的违法行为", "依法实行相对集中行政处罚权管理的行政区域，由实行相对集中行政处罚权管理确定的机构处理", .impose⟩
theorem rule_50564963874a_60 (e : Evidence) :
    inspectCase check_50564963874a_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_50564963874a_60.situation = .yes ∧ e.responseScope check_50564963874a_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_50564963874a_60.branch e = .yes ∧
    e.record check_50564963874a_60.branch check_50564963874a_60.response = .yes :=
  documented_iff check_50564963874a_60 e
example : tests check_50564963874a_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文节选
第二十八条（节选）　违反本条例规定触犯刑律构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_4c6156388635_28 : Rule :=
  ⟨"违反本条例规定触犯刑律构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_4c6156388635_28 (e : Evidence) :
    inspectCase check_4c6156388635_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4c6156388635_28.situation = .yes ∧ e.responseScope check_4c6156388635_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4c6156388635_28.branch e = .yes ∧
    e.record check_4c6156388635_28.branch check_4c6156388635_28.response = .yes :=
  documented_iff check_4c6156388635_28 e
example : tests check_4c6156388635_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《齐齐哈尔市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08
原文节选
第十六条（节选）　重点限养区内，无养犬许可证养犬的或逾期不登记注册的，由限制养犬工作办公室没收其犬，对单位处以5000元罚款，对公民处以1000元罚款。
处罚条件及认定核对
-/
def check_4db21f02bdcc_16 : Rule :=
  ⟨"重点限养区内，无养犬许可证养犬的或逾期不登记注册的", "由限制养犬工作办公室没收其犬，对单位处以5000元罚款，对公民处以1000元罚款", .impose⟩
theorem rule_4db21f02bdcc_16 (e : Evidence) :
    inspectCase check_4db21f02bdcc_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4db21f02bdcc_16.situation = .yes ∧ e.responseScope check_4db21f02bdcc_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4db21f02bdcc_16.branch e = .yes ∧
    e.record check_4db21f02bdcc_16.branch check_4db21f02bdcc_16.response = .yes :=
  documented_iff check_4db21f02bdcc_16 e
example : tests check_4db21f02bdcc_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
