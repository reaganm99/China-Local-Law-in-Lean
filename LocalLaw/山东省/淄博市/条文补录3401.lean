import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第三十四条（节选）　专利管理部门工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任:（一）包庇或者放纵假冒专利、侵犯专利权的单位或者个人的；（二）向假冒专利、侵犯专利权的单位或者个人泄露信息，帮助其逃避查处的；（三）泄露当事人商业秘密的；（四）泄露举报人信息的；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_c70014a067ec_34 : Rule := ⟨"专利管理部门工作人员", "依法给予处分", none, none, .discipline,
    "包庇或者放纵假冒专利、侵犯专利权的单位或者个人的", ["向假冒专利、侵犯专利权的单位或者个人泄露信息，帮助其逃避查处的", "泄露当事人商业秘密的", "泄露举报人信息的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_c70014a067ec_34 (e : Evidence) :
    review check_c70014a067ec_34 e = .matched ↔ supported check_c70014a067ec_34 e :=
  matched_iff check_c70014a067ec_34 e
example : tests check_c70014a067ec_34 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第五十五条（节选）　行政机关及其工作人员在全域公园城市建设管理工作中有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照本条例规定组织编制全域公园城市建设规划的；（二）未按照本条例规定开展全域公园城市建设管理工作，造成较大损失或者严重不良影响的；（三）未依法及时受理举报或者受理后未及时处理的；（四）有其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为处分核对
-/
def check_4e77e667146b_55 : Rule := ⟨"行政机关及其工作人员在全域公园城市建设管理工作中", "依法给予处分", none, none, .discipline,
    "未按照本条例规定组织编制全域公园城市建设规划的", ["未按照本条例规定开展全域公园城市建设管理工作，造成较大损失或者严重不良影响的", "未依法及时受理举报或者受理后未及时处理的", "有其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_4e77e667146b_55 (e : Evidence) :
    review check_4e77e667146b_55 e = .matched ↔ supported check_4e77e667146b_55 e :=
  matched_iff check_4e77e667146b_55 e
example : tests check_4e77e667146b_55 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第三十八条（节选）　文物行政部门及其工作人员有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法实施行政许可或者行政处罚的；（二）发现文物违法行为不予查处的；（三）接到发现文物的报告不立即到达现场或者不及时采取措施，造成损失的；（四）非法借用、侵占国有文物的；（五）贪污、挪用文物保护经费的；（六）其他滥用职权、玩忽职守、徇私舞弊的。
列举行为处分核对
-/
def check_da961abc1585_38 : Rule := ⟨"文物行政部门及其工作人员", "对负有责任的主管人员和其他直接责任人员依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "违法实施行政许可或者行政处罚的", ["发现文物违法行为不予查处的", "接到发现文物的报告不立即到达现场或者不及时采取措施，造成损失的", "非法借用、侵占国有文物的", "贪污、挪用文物保护经费的", "其他滥用职权、玩忽职守、徇私舞弊的"]⟩
theorem rule_da961abc1585_38 (e : Evidence) :
    review check_da961abc1585_38 e = .matched ↔ supported check_da961abc1585_38 e :=
  matched_iff check_da961abc1585_38 e
example : tests check_da961abc1585_38 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第四十九条（节选）　住房城乡建设行政主管部门以及其他有关部门工作人员滥用职权、徇私舞弊、玩忽职守的，依法给予处分。
履职行为处分核对
-/
def check_9dc7230bb69a_49 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "住房城乡建设行政主管部门以及其他有关部门工作人员滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_9dc7230bb69a_49 (e : Evidence) :
    review check_9dc7230bb69a_49 e = .matched ↔ supported check_9dc7230bb69a_49 e :=
  matched_iff check_9dc7230bb69a_49 e
example : tests check_9dc7230bb69a_49 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《淄博市烟草专卖管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9
原文节选
第二十二条（节选）　违反本办法规定，烟草专卖行政主管部门和其他行政部门的工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）不符合许可条件给予许可或者超越职权许可的；（二）发现违法行为不依法予以查处的；（三）索贿、受贿或者接受可能影响公正执行职务的不当利益的；（四）其他滥用职权、徇私舞弊、玩忽职守的行为。
列举行为处分核对
-/
def check_15b5ac0d291c_22 : Rule := ⟨"违反本办法规定，烟草专卖行政主管部门和其他行政部门的工作人员", "依法给予处分", none, none, .discipline,
    "不符合许可条件给予许可或者超越职权许可的", ["发现违法行为不依法予以查处的", "索贿、受贿或者接受可能影响公正执行职务的不当利益的", "其他滥用职权、徇私舞弊、玩忽职守的行为"]⟩
theorem rule_15b5ac0d291c_22 (e : Evidence) :
    review check_15b5ac0d291c_22 e = .matched ↔ supported check_15b5ac0d291c_22 e :=
  matched_iff check_15b5ac0d291c_22 e
example : tests check_15b5ac0d291c_22 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第八十六条（节选）　城市管理部门、街道办事处、镇人民政府、居民委员会和其他有关部门、单位的工作人员在物业管理工作中，有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照本条例规定对住宅小区承接查验进行监督的；（二）未按照本条例规定筹备、组织召开业主大会会议的；（三）未按照本条例规定组织成立物业管理委员会的；（四）未按照本条例规定建立物业管理工作协调制度的；（五）发现违法行为或者接到违法行为报告、投诉不及时作出处理的；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_a19fcb1ab656_86 : Rule := ⟨"城市管理部门、街道办事处、镇人民政府、居民委员会和其他有关部门、单位的工作人员在物业管理工作中，", "依法给予处分", none, none, .discipline,
    "未按照本条例规定对住宅小区承接查验进行监督的", ["未按照本条例规定筹备、组织召开业主大会会议的", "未按照本条例规定组织成立物业管理委员会的", "未按照本条例规定建立物业管理工作协调制度的", "发现违法行为或者接到违法行为报告、投诉不及时作出处理的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_a19fcb1ab656_86 (e : Evidence) :
    review check_a19fcb1ab656_86 e = .matched ↔ supported check_a19fcb1ab656_86 e :=
  matched_iff check_a19fcb1ab656_86 e
example : tests check_a19fcb1ab656_86 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第五十一条（节选）　发展改革部门和其他有关部门工作人员，在节能监督管理工作中有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）对不符合条件的节能评估报告予以审查通过的；（二）对未经节能评估审查或者经审查未通过的政府投资项目予以批准的；（三）泄露企业商业秘密的；（四）利用职务之便谋取不正当利益的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_95c5e029e881_51 : Rule := ⟨"发展改革部门和其他有关部门工作人员，在节能监督管理工作中", "依法给予处分", none, none, .discipline,
    "对不符合条件的节能评估报告予以审查通过的", ["对未经节能评估审查或者经审查未通过的政府投资项目予以批准的", "泄露企业商业秘密的", "利用职务之便谋取不正当利益的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_95c5e029e881_51 (e : Evidence) :
    review check_95c5e029e881_51 e = .matched ↔ supported check_95c5e029e881_51 e :=
  matched_iff check_95c5e029e881_51 e
example : tests check_95c5e029e881_51 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
