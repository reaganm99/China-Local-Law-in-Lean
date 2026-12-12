import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《齐齐哈尔市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818aabe5969
原文节选
第十六条（节选）　违反本条例规定，擅自转让、出租、抵押、外借中小学校用地或者以其他方式改变用途非法谋利的，以及民办中小学校终止办学未办理用地变更手续的，由市、县（市）国土资源行政管理部门责令限期改正，
限期指令核对
-/
def check_926f2a0c6d85_16 : Rule := ⟨"违反本条例规定，擅自转让、出租、抵押、外借中小学校用地或者以其他方式改变用途非法谋利的，以及民办中小学校终止办学未办理用地变更手续的", "市、县（市）国土资源行政管理部门", "", .deadline, "改正"⟩
theorem rule_926f2a0c6d85_16 (e : Evidence) :
    review check_926f2a0c6d85_16 e = .matched ↔ matched check_926f2a0c6d85_16 e :=
  matched_iff check_926f2a0c6d85_16 e
example : tests check_926f2a0c6d85_16 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第五十二条（节选）　城乡规划编制单位超越资质等级许可的范围承揽规划编制任务，未按照国家、省、市技术标准和城乡规划行政主管部门核发的规划条件编制规划，以及出具虚假日照分析报告的，由项目所在地城乡规划行政主管部门责令限期改正，
限期指令核对
-/
def check_50564963874a_52 : Rule := ⟨"城乡规划编制单位超越资质等级许可的范围承揽规划编制任务，未按照国家、省、市技术标准和城乡规划行政主管部门核发的规划条件编制规划，以及出具虚假日照分析报告的", "项目所在地城乡规划行政主管部门", "", .deadline, "改正"⟩
theorem rule_50564963874a_52 (e : Evidence) :
    review check_50564963874a_52 e = .matched ↔ matched check_50564963874a_52 e :=
  matched_iff check_50564963874a_52 e
example : tests check_50564963874a_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第五十三条（节选）　未在项目施工现场设置规划公示牌或者公示牌不符合规定的，由市、县（市）城乡规划行政主管部门责令限期改正；
限期指令核对
-/
def check_50564963874a_53 : Rule := ⟨"未在项目施工现场设置规划公示牌或者公示牌不符合规定的", "市、县（市）城乡规划行政主管部门", "", .deadline, "改正"⟩
theorem rule_50564963874a_53 (e : Evidence) :
    review check_50564963874a_53 e = .matched ↔ matched check_50564963874a_53 e :=
  matched_iff check_50564963874a_53 e
example : tests check_50564963874a_53 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第五十四条（节选）　擅自变更建筑物外立面造型或者色彩，以及擅自变更广场、绿地等其他景观设计的，由市、县（市）城乡规划行政主管部门责令限期改正，
限期指令核对
-/
def check_50564963874a_54 : Rule := ⟨"擅自变更建筑物外立面造型或者色彩，以及擅自变更广场、绿地等其他景观设计的", "市、县（市）城乡规划行政主管部门", "", .deadline, "改正"⟩
theorem rule_50564963874a_54 (e : Evidence) :
    review check_50564963874a_54 e = .matched ↔ matched check_50564963874a_54 e :=
  matched_iff check_50564963874a_54 e
example : tests check_50564963874a_54 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第五十五条（节选）　在城市、镇规划区内，未取得建设工程规划许可证进行建设，未按照建设工程规划许可证规定内容进行建设或者利用失效的建设工程规划许可证进行建设的，由市、县（市）城乡规划行政主管部门责令停止建设；
责令事项核对
-/
def check_50564963874a_55 : Rule := ⟨"在城市、镇规划区内，未取得建设工程规划许可证进行建设，未按照建设工程规划许可证规定内容进行建设或者利用失效的建设工程规划许可证进行建设的", "市、县（市）城乡规划行政主管部门", "", .unmarked, "停止建设"⟩
theorem rule_50564963874a_55 (e : Evidence) :
    review check_50564963874a_55 e = .matched ↔ matched check_50564963874a_55 e :=
  matched_iff check_50564963874a_55 e
example : tests check_50564963874a_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《齐齐哈尔市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac54f7626fc
原文节选
第十五条（节选）　对于已经建成的违法建设，尚可采取改正措施消除对规划实施影响的，由违法建设治理机关责令限期改正。
限期指令核对
-/
def check_8245e507c89a_15 : Rule := ⟨"对于已经建成的违法建设，尚可采取改正措施消除对规划实施影响的", "违法建设治理机关", "", .deadline, "改正"⟩
theorem rule_8245e507c89a_15 (e : Evidence) :
    review check_8245e507c89a_15 e = .matched ↔ matched check_8245e507c89a_15 e :=
  matched_iff check_8245e507c89a_15 e
example : tests check_8245e507c89a_15 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
