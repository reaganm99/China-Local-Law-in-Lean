import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《重庆市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d
原文节选
第七条（节选）　重大科技成果转化项目是指经认定符合产业发展方向，技术先进、适用，实施后能形成规模，能产生重大经济、社会和环境效益，且具有较大难度的科技成果转化项目。
同版术语与属类核对
-/
def check_a891e7501187_7 : Rule :=
  ⟨"a891e7501187_7", "重大科技成果转化项目", none, "经认定符合产业发展方向，技术先进、适用，实施后能形成规模，能产生重大经济、社会和环境效益，且具有较大难度", "科技成果转化项目"⟩
theorem rule_a891e7501187_7 (e : Evidence) :
    review check_a891e7501187_7 e = .fits ↔ e.key = check_a891e7501187_7.key ∧ validName check_a891e7501187_7 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_a891e7501187_7.category = .yes ∧
      e.testFact e.objectId check_a891e7501187_7.qualifier = .yes :=
  fits_iff check_a891e7501187_7 e
example : tests check_a891e7501187_7 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第三条（节选）　本条例所称信访，是指公民、法人或者其他组织采用网络、书信、传真、电话、走访等形式，向国家机关反映情况，提出建议、意见或者投诉请求，依法由有关国家机关处理的活动。
同版术语与属类核对
-/
def check_1c2cf33144fc_3 : Rule :=
  ⟨"1c2cf33144fc_3", "信访", none, "公民、法人或者其他组织采用网络、书信、传真、电话、走访等形式，向国家机关反映情况，提出建议、意见或者投诉请求，依法由有关国家机关处理", "活动"⟩
theorem rule_1c2cf33144fc_3 (e : Evidence) :
    review check_1c2cf33144fc_3 e = .fits ↔ e.key = check_1c2cf33144fc_3.key ∧ validName check_1c2cf33144fc_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_1c2cf33144fc_3.category = .yes ∧
      e.testFact e.objectId check_1c2cf33144fc_3.qualifier = .yes :=
  fits_iff check_1c2cf33144fc_3 e
example : tests check_1c2cf33144fc_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文节选
第二条（节选）　归侨是指回国定居的华侨。
同版术语与属类核对
-/
def check_9c2f813d52fd_2 : Rule :=
  ⟨"9c2f813d52fd_2", "归侨", none, "回国定居", "华侨"⟩
theorem rule_9c2f813d52fd_2 (e : Evidence) :
    review check_9c2f813d52fd_2 e = .fits ↔ e.key = check_9c2f813d52fd_2.key ∧ validName check_9c2f813d52fd_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_9c2f813d52fd_2.category = .yes ∧
      e.testFact e.objectId check_9c2f813d52fd_2.qualifier = .yes :=
  fits_iff check_9c2f813d52fd_2 e
example : tests check_9c2f813d52fd_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
