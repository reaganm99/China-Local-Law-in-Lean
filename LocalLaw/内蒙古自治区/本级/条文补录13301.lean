import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第四条（节选）　人才发展促进工作应当坚持中国共产党的全面领导，坚持人才引领发展，坚持面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，坚持全方位培养用好人才，坚持深化人才发展体制机制改革，坚持聚天下英才而用之，坚持营造识才爱才敬才用才的环境，坚持弘扬科学家精神，推动高层次人才培养集聚。
同一义务下的连续要求记录
-/
def check_1ae0a7d47f2d_4 : Rule :=
  ⟨"人才发展促进工作", ["坚持中国共产党的全面领导", "坚持人才引领发展", "坚持面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康", "坚持全方位培养用好人才", "坚持深化人才发展体制机制改革", "坚持聚天下英才而用之", "坚持营造识才爱才敬才用才的环境", "坚持弘扬科学家精神", "推动高层次人才培养集聚"]⟩
theorem rule_1ae0a7d47f2d_4 (e : Evidence) :
    complete check_1ae0a7d47f2d_4 e = true ↔ e.sameCase = true ∧ e.context check_1ae0a7d47f2d_4.subject = .yes ∧
      (∃ a ∈ check_1ae0a7d47f2d_4.actions, documented check_1ae0a7d47f2d_4 e a = true) ∧
      ∀ a ∈ check_1ae0a7d47f2d_4.actions, e.applicable a = .no ∨ documented check_1ae0a7d47f2d_4 e a = true :=
  complete_iff check_1ae0a7d47f2d_4 e
set_option maxRecDepth 4096 in
example : tests check_1ae0a7d47f2d_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第四条（节选）　备案审查工作应当以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，以铸牢中华民族共同体意识为工作主线，实行有件必备、有备必审、有错必纠，保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一。
同一义务下的连续要求记录
-/
def check_db7642a8880c_4 : Rule :=
  ⟨"备案审查工作", ["以习近平新时代中国特色社会主义思想为指导", "贯彻习近平法治思想", "坚持党的领导、人民当家作主、依法治国有机统一", "以铸牢中华民族共同体意识为工作主线", "实行有件必备、有备必审、有错必纠", "保证党中央决策部署贯彻落实", "保障宪法和法律实施", "保护公民、法人和其他组织的合法权益", "维护国家法制统一"]⟩
theorem rule_db7642a8880c_4 (e : Evidence) :
    complete check_db7642a8880c_4 e = true ↔ e.sameCase = true ∧ e.context check_db7642a8880c_4.subject = .yes ∧
      (∃ a ∈ check_db7642a8880c_4.actions, documented check_db7642a8880c_4 e a = true) ∧
      ∀ a ∈ check_db7642a8880c_4.actions, e.applicable a = .no ∨ documented check_db7642a8880c_4 e a = true :=
  complete_iff check_db7642a8880c_4 e
set_option maxRecDepth 4096 in
example : tests check_db7642a8880c_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第三条（节选）　体育工作应当坚持中国共产党的领导，坚持以人民为中心，以铸牢中华民族共同体意识为工作主线，实施全民健身战略，优先发展青少年和学校体育，推动竞技体育改革发展，促进体育产业、体育文化高质量发展，推进健康内蒙古建设。
同一义务下的连续要求记录
-/
def check_35eaa63dfc74_3 : Rule :=
  ⟨"体育工作", ["坚持中国共产党的领导", "坚持以人民为中心", "以铸牢中华民族共同体意识为工作主线", "实施全民健身战略", "优先发展青少年和学校体育", "推动竞技体育改革发展", "促进体育产业、体育文化高质量发展", "推进健康内蒙古建设"]⟩
theorem rule_35eaa63dfc74_3 (e : Evidence) :
    complete check_35eaa63dfc74_3 e = true ↔ e.sameCase = true ∧ e.context check_35eaa63dfc74_3.subject = .yes ∧
      (∃ a ∈ check_35eaa63dfc74_3.actions, documented check_35eaa63dfc74_3 e a = true) ∧
      ∀ a ∈ check_35eaa63dfc74_3.actions, e.applicable a = .no ∨ documented check_35eaa63dfc74_3 e a = true :=
  complete_iff check_35eaa63dfc74_3 e
set_option maxRecDepth 4096 in
example : tests check_35eaa63dfc74_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第四十二条（节选）　具有重要生态功能的未利用地应当依法划入生态保护红线，实施严格保护。
同一义务下的连续要求记录
-/
def check_6e04ed47fe64_42 : Rule :=
  ⟨"具有重要生态功能的未利用地", ["依法划入生态保护红线", "实施严格保护"]⟩
theorem rule_6e04ed47fe64_42 (e : Evidence) :
    complete check_6e04ed47fe64_42 e = true ↔ e.sameCase = true ∧ e.context check_6e04ed47fe64_42.subject = .yes ∧
      (∃ a ∈ check_6e04ed47fe64_42.actions, documented check_6e04ed47fe64_42 e a = true) ∧
      ∀ a ∈ check_6e04ed47fe64_42.actions, e.applicable a = .no ∨ documented check_6e04ed47fe64_42 e a = true :=
  complete_iff check_6e04ed47fe64_42 e
set_option maxRecDepth 4096 in
example : tests check_6e04ed47fe64_42 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第五十三条（节选）　自治区人民政府应当根据不同地域类型、耕地资源、人口密度、农村牧区生产生活习惯等因素，依法依规分类制定宅基地面积控制标准，确保土地公有性质不变、耕地红线不突破、农牧民利益不受损。
同一义务下的连续要求记录
-/
def check_6e04ed47fe64_53 : Rule :=
  ⟨"自治区人民政府", ["根据不同地域类型、耕地资源、人口密度、农村牧区生产生活习惯等因素", "依法依规分类制定宅基地面积控制标准", "确保土地公有性质不变、耕地红线不突破、农牧民利益不受损"]⟩
theorem rule_6e04ed47fe64_53 (e : Evidence) :
    complete check_6e04ed47fe64_53 e = true ↔ e.sameCase = true ∧ e.context check_6e04ed47fe64_53.subject = .yes ∧
      (∃ a ∈ check_6e04ed47fe64_53.actions, documented check_6e04ed47fe64_53 e a = true) ∧
      ∀ a ∈ check_6e04ed47fe64_53.actions, e.applicable a = .no ∨ documented check_6e04ed47fe64_53 e a = true :=
  complete_iff check_6e04ed47fe64_53 e
set_option maxRecDepth 4096 in
example : tests check_6e04ed47fe64_53 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第三条（节选）　常务委员会应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，以铸牢中华民族共同体意识为主线，依照宪法和法律规定行使职权，保障和促进本行政区域内的社会主义物质文明、政治文明、精神文明、社会文明、生态文明协调发展。
同一义务下的连续要求记录
-/
def check_af4a7468d5b3_3 : Rule :=
  ⟨"常务委员会", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "以铸牢中华民族共同体意识为主线", "依照宪法和法律规定行使职权", "保障和促进本行政区域内的社会主义物质文明、政治文明、精神文明、社会文明、生态文明协调发展"]⟩
theorem rule_af4a7468d5b3_3 (e : Evidence) :
    complete check_af4a7468d5b3_3 e = true ↔ e.sameCase = true ∧ e.context check_af4a7468d5b3_3.subject = .yes ∧
      (∃ a ∈ check_af4a7468d5b3_3.actions, documented check_af4a7468d5b3_3 e a = true) ∧
      ∀ a ∈ check_af4a7468d5b3_3.actions, e.applicable a = .no ∨ documented check_af4a7468d5b3_3 e a = true :=
  complete_iff check_af4a7468d5b3_3 e
set_option maxRecDepth 4096 in
example : tests check_af4a7468d5b3_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第三十二条（节选）　全社会应当树立关心、爱护未成年人的良好风尚，保护未成年人合法权益，优化未成年人成长环境。
同一义务下的连续要求记录
-/
def check_061993441a02_32 : Rule :=
  ⟨"全社会", ["树立关心、爱护未成年人的良好风尚", "保护未成年人合法权益", "优化未成年人成长环境"]⟩
theorem rule_061993441a02_32 (e : Evidence) :
    complete check_061993441a02_32 e = true ↔ e.sameCase = true ∧ e.context check_061993441a02_32.subject = .yes ∧
      (∃ a ∈ check_061993441a02_32.actions, documented check_061993441a02_32 e a = true) ∧
      ∀ a ∈ check_061993441a02_32.actions, e.applicable a = .no ∨ documented check_061993441a02_32 e a = true :=
  complete_iff check_061993441a02_32 e
set_option maxRecDepth 4096 in
example : tests check_061993441a02_32 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第三十七条（节选）　加强社会治理应当坚持党建引领，健全基层党组织领导的自治、法治、德治相结合的基层社会治理体系，完善基层民主协商制度，提升基层常态化治理能力，建设人人有责、人人尽责、人人享有的社会治理共同体。
同一义务下的连续要求记录
-/
def check_18b607b76238_37 : Rule :=
  ⟨"加强社会治理", ["坚持党建引领", "健全基层党组织领导的自治、法治、德治相结合的基层社会治理体系", "完善基层民主协商制度", "提升基层常态化治理能力", "建设人人有责、人人尽责、人人享有的社会治理共同体"]⟩
theorem rule_18b607b76238_37 (e : Evidence) :
    complete check_18b607b76238_37 e = true ↔ e.sameCase = true ∧ e.context check_18b607b76238_37.subject = .yes ∧
      (∃ a ∈ check_18b607b76238_37.actions, documented check_18b607b76238_37 e a = true) ∧
      ∀ a ∈ check_18b607b76238_37.actions, e.applicable a = .no ∨ documented check_18b607b76238_37 e a = true :=
  complete_iff check_18b607b76238_37 e
set_option maxRecDepth 4096 in
example : tests check_18b607b76238_37 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
